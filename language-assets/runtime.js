(function(){
'use strict'; const cfg=window.MushafiLocaleConfig;if(!cfg)return;let pack=null,once=false,hisnChoice='ar',uiChoice='ar',quranPack=null,quranChoice=null,seq=0,seqQ=0;const st={get:(k,d)=>{try{return localStorage.getItem(k)||d}catch{return d}},set:(k,v)=>{try{localStorage.setItem(k,v)}catch{}}};const keys={h:'qz:adhkar-text-5.0:v1',i:'qz:separate-ui-language:v1',q:'qz:mushaf-meanings:v1'};const E=x=>String(x??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));const norm=z=>String(z).normalize('NFKD').replace(/\p{M}/gu,'').replace(/[أإآ]/g,'ا').toLowerCase();const globe='<svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="9"/><ellipse cx="12" cy="12" rx="4" ry="9"/><path d="M3 12h18"/></svg>';const find=code=>cfg.locales.find(l=>l.code===code);const legacyEnglish=cfg.legacyEnglish||[];const ready=()=>[...legacyEnglish,...cfg.quran.filter(x=>x.runtimeFile||x.pageVolumes)];const edition=id=>ready().find(x=>x.id===id);const hisnLocales=cfg.locales.filter(x=>x.version==='5.0');const sourcesLocales=cfg.locales.filter(x=>x.code==='ar'||x.version==='5.0');let initial=null, rerender=()=>{}, prefsRoute=()=>false, setApp=null;
async function digest(bytes){if(!globalThis.crypto?.subtle)throw Error('Secure local asset context required');const hash=await crypto.subtle.digest('SHA-256',bytes);return Array.from(new Uint8Array(hash),b=>b.toString(16).padStart(2,'0')).join('');}
async function raw(file,expected,base="language-assets"){const r=await fetch(`${base}/${file}`);if(!r.ok)throw Error('Reading pack unavailable');const bytes=await r.arrayBuffer();if(await digest(bytes)!==expected)throw Error('Reading pack integrity check failed');return JSON.parse(new TextDecoder('utf-8',{fatal:true}).decode(bytes));}

// Adhkar meanings use the same exact, pinned text editions as the translated Mushaf.
const defaultEnglishMeaning='english_saheeh';
const adhMeaningEditions=cfg.adhMeaningEditions;
const hisnAvailable=code=>hisnLocales.some(x=>x.code===code);
const adhOnlyLocales=Object.entries(adhMeaningEditions).filter(([code])=>!hisnAvailable(code)).map(([code,[id]])=>{const e=edition(id);return {code,native:e.nameArabic,ar:e.nameArabic,english:e.nameEnglish,meaningOnly:true};});
const adhLocales=[...hisnLocales,...adhOnlyLocales];
const loadedQuran=new Map();let adhMeaningPack=null,adhMeaningEdition=null,adhMeaningTurn=0;
function cachedQuran(e){
 const existing=loadedQuran.get(e.id);if(existing){loadedQuran.delete(e.id);loadedQuran.set(e.id,existing);return existing;}
 const p=e.legacyFile?loadLegacyEnglish(e):loadPublisherQuran(e);loadedQuran.set(e.id,p);
 while(loadedQuran.size>3)loadedQuran.delete(loadedQuran.keys().next().value);
 p.catch(()=>{if(loadedQuran.get(e.id)===p)loadedQuran.delete(e.id);});return p;
}
function meaningChoice(lang){
 if(lang==='en')return edition(quranChoice)?.legacyFile?quranChoice:defaultEnglishMeaning;
 const choices=adhMeaningEditions[lang];return choices?.includes(quranChoice)?quranChoice:choices?.[0];
}
async function syncAdhMeaning(){
 const turn=++adhMeaningTurn, lang=hisnChoice, id=meaningChoice(lang);
 if(adhMeaningEdition!==id){adhMeaningPack=null;adhMeaningEdition=null;}
 if(!id||adhMeaningPack)return;
 try{const p=await cachedQuran(edition(id));if(turn===adhMeaningTurn&&hisnChoice===lang&&meaningChoice(lang)===id){adhMeaningPack=p;adhMeaningEdition=id;}}catch{/* keep Arabic when the exact pack is unavailable */}
}
function adhMeaningRows(refs){if(!adhMeaningPack||adhMeaningEdition!==meaningChoice(hisnChoice)||!refs.length)return '';
 const k=uiChoice==='en',p=adhMeaningPack.p,lang=E(p.language),dir=E(p.direction);
 // A joint publisher text cannot be shown as the meaning of only one numbered verse.
 const matched=refs.map(([s,a,partial])=>({ref:`${s}:${a}`,partial,row:adhMeaningPack.index.get(`${s}:${a}`)})).filter(x=>x.row&&!x.row.publisherRange&&!x.row.aliasOf);
 if(!matched.length)return '';
 return `<div class="mshf-adh-quran-meanings" aria-label="${k?'Quran verse meaning':'معنى الآيات'}" data-meaning-edition="${E(adhMeaningEdition)}">${matched.map(({ref,partial,row})=>{const notes=[...(row.layoutNotes||[]).map(n=>n.text),...(row.notes||[]).map(n=>n.marker?`${n.marker}. ${n.text}`:n.text)];return `<div class="mshf-adh-quran-meaning" data-meaning-ref="${E(ref)}" data-meaning-scope="${partial?'full-verse-for-excerpt':'full-verse'}"><div class="mshf-adh-quran-meaning-label">${partial?(k?'Meaning of the full verse':'معنى الآية كاملة'):(k?'Verse meaning':'معنى الآية')}</div><p lang="${lang}" dir="${dir}" translate="no">${E(row.text)}</p>${notes.length?`<details class="mshf-meaning-notes"><summary>${k?'More':'المزيد'}</summary>${notes.map(text=>`<p lang="${lang}" dir="${dir}" translate="no">${E(text)}</p>`).join('')}</details>`:''}</div>`;}).join('')}</div>`;
}
const adhVerseSpan=(s,a,b,firstPartial=false)=>Array.from({length:b-a+1},(_,i)=>[s,a+i,firstPartial&&i===0]);
function adhSurahMeanings(s){return adhMeaningRows(adhVerseSpan(s,1,DATA.verses[s-1].length));}
const adhInlineRefs={"general-duaa-dain-malik":[[3,26,true,"تُؤْتِي الْمُلْكَ مَنْ تَشَاءُ، وَتَنْزِعُ الْمُلْكَ مِمَّنْ تَشَاءُ، وَتُعِزُّ مَنْ تَشَاءُ، وَتُذِلُّ مَنْ تَشَاءُ، بِيَدِكَ الْخَيْرُ، إِنَّكَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ"]],"general-wahhab-happiness":[[11,108,true,"وَأَمَّا ٱلَّذِينَ سُعِدُوا۟ فَفِى ٱلْجَنَّةِ خَٰلِدِينَ فِيهَا مَا دَامَتِ ٱلسَّمَٰوَٰتُ وَٱلْأَرْضُ"],[50,35,false,"لَهُم مَّا يَشَآءُونَ فِيهَا وَلَدَيْنَا مَزِيدٌ"],[3,170,false,"فَرِحِينَ بِمَآ ءَاتَىٰهُمُ ٱللَّهُ مِن فَضْلِهِۦ وَيَسْتَبْشِرُونَ بِٱلَّذِينَ لَمْ يَلْحَقُوا۟ بِهِم مِّنْ خَلْفِهِمْ أَلَّا خَوْفٌ عَلَيْهِمْ وَلَا هُمْ يَحْزَنُونَ"]],"general-wahhab-forgiveness":[[38,35,true,"رَبِّ ٱغْفِرْ لِى وَهَبْ لِى مُلْكًا لَّا يَنۢبَغِى لِأَحَدٍ مِّنۢ بَعْدِىٓ إِنَّكَ أَنتَ ٱلْوَهَّابُ"],[27,16,true,"وَأُوتِينَا مِن كُلِّ شَىْءٍ إِنَّ هَٰذَا لَهُوَ ٱلْفَضْلُ ٱلْمُبِينُ"]],"general-more-wide":[[4,32,true,"وَسْـَٔلُوا۟ ٱللَّهَ مِن فَضْلِهِۦٓ"]],"general-more-wadud":[[6,64,true,"قُلِ ٱللَّهُ يُنَجِّيكُم مِّنْهَا وَمِن كُلِّ كَرْبٍ"],[39,36,true,"أَلَيْسَ ٱللَّهُ بِكَافٍ عَبْدَهُۥ"]],"general-more-relief":[[10,62,true,"لَا خَوْفٌ عَلَيْهِمْ وَلَا هُمْ يَحْزَنُونَ"]],"new-hisn-50":[[23,14,true,"فَتَبارَكَ اللَّهُ أَحْسَنُ الْخَالِقِينَ"]]};
function adhCardMeanings(item,id){if(!adhMeaningPack)return '';const inline=adhInlineRefs[id];if(inline&&typeof item.text==='string'){const clean=adhArabicKey(item.text.replace(/<[^>]*>/g,''));return adhMeaningRows(inline.filter(([, , ,phrase])=>clean.includes(adhArabicKey(phrase))));}if(item.quranSlice){const [s,a,from,to]=item.quranSlice;const n=DATA.verses[s-1][a-1].split(' ').length;return adhMeaningRows([[s,a,from>0||(to!=null&&to<n)]]);}if(item.quranPhrase){const [s,a,b]=item.quranPhrase;return adhMeaningRows(adhVerseSpan(s,a,b,item.quranFirstVersePartial!==false));}if(item.quranRange){return adhMeaningRows(adhVerseSpan(...item.quranRange));}if(item.quranVerse){return adhMeaningRows([[...item.quranVerse,false]]);}return '';}
// Static pilgrimage blocks predate the verse-reference fields. Only use these audited locations,
// and only if their existing Arabic matches the referenced published verse (or part of it).
const pilgrimageRefs={'pil-tawaf-corner':[2,201,201],'tawaf-q-1':[3,8,8],'tawaf-q-2':[3,38,38],'tawaf-q-3':[7,23,23],'tawaf-q-4':[14,40,40],'tawaf-q-5':[14,41,41],'tawaf-q-6':[21,87,87],'tawaf-r-1':[28,24,24],'tawaf-h-4':[21,83,83],'tawaf-children-1':[25,74,74],'tawaf-children-2':[14,40,40],'tawaf-world-2':[20,25,28],'tawaf-world-3':[20,114,114],'pil-sai-start':[2,158,158]};
function adhArabicKey(text){return text.normalize('NFKD').replace(/[\p{M}ـ]/gu,'').replace(/[أإآٱ]/g,'ا').replace(/ى/g,'ي').replace(/[^\p{Script=Arabic}]/gu,'');}
function pilgrimageMeanings(root){if(!root||!adhMeaningPack)return;for(const [key,[s,a,b]] of Object.entries(pilgrimageRefs)){const container=key.startsWith('pil-')?root.querySelector('#'+key):root.querySelector(`[data-adh-count="${key}"]`)?.closest('.pil-example');const arabic=container?.querySelector('p[lang=ar]');if(!arabic||arabic.nextElementSibling?.matches('.mshf-adh-quran-meanings'))continue;const want=DATA.verses[s-1].slice(a-1,b).map(adhArabicKey),combined=want.join(''),visible=adhArabicKey(arabic.textContent);if(!visible||!combined.includes(visible))continue;arabic.insertAdjacentHTML('afterend',adhMeaningRows(adhVerseSpan(s,a,b,!visible.startsWith(want[0])) .map((r,i)=>[r[0],r[1],r[2]||(a===b&&visible!==combined)])));}}

async function selectHisn(lang,repaint=true){if(!adhLocales.some(l=>l.code===lang))return;const token=++seq;try{let p=null;if(lang!=='ar'&&hisnAvailable(lang)){const spec=cfg.hisn[lang];if(!spec)return;p=await raw(`hisn/${lang}.json`,spec.sha);if(p.locale!==lang||p.arabicEdition!=='5.0'||p.layoutSha256!==cfg.layoutSha||p.text.length!==1291||p.text.some(t=>typeof t!=='string'||!t))throw Error('Malformed Hisn pack');}if(token!==seq)return;pack=p;hisnChoice=lang;st.set(keys.h,lang);await syncAdhMeaning();if(token===seq&&repaint)return rerender();}catch{if(token===seq&&repaint)rerender();}}
async function loadLegacyEnglish(e){const p=await raw(e.legacyFile,e.legacyHash,'quran-tools');if(p.version!==e.version||typeof p.notice!=='string'||!Array.isArray(p.chapters)||p.chapters.length!==114||!p.chapters.every((c,i)=>Array.isArray(c)&&c.length===DATA.verses[i].length&&c.every(r=>Array.isArray(r)&&r.length===2&&typeof r[0]==='string'&&r[0].length&&typeof r[1]==='string')))throw Error('Invalid English edition');const index=new Map();p.chapters.forEach((c,s)=>c.forEach(([text,footnote],a)=>index.set((s+1)+':'+(a+1),{text,layoutNotes:footnote?[{text:footnote}]:[]})));return {p:{language:'en',direction:'ltr'},index};}
async function loadPublisherQuran(e){
 const p=await raw(e.runtimeFile,e.runtimeHash),s=DATA.verses;
 if(p.id!==e.id||p.publisherFileOnly!==true||p.thirdPartyText!==false||!['ltr','rtl'].includes(p.direction)||typeof p.language!=='string'||!Array.isArray(p.rows)||p.rows.length!==6236||!Array.isArray(p.surahLengths)||p.surahLengths.length!==s.length||p.surahLengths.some((n,i)=>n!==s[i].length))throw Error('Malformed publisher pack');
 const index=new Map();for(const r of p.rows){const k=`${r.surah}:${r.ayah}`;if(!Number.isInteger(r.surah)||!Number.isInteger(r.ayah)||r.surah<1||r.surah>s.length||r.ayah<1||r.ayah>s[r.surah-1].length||index.has(k)||typeof r.text!=='string'||!r.text.trim())throw Error('Invalid publisher verse key');index.set(k,r);}return {p,index};
}
async function selectQuran(id,repaint=true){const e=edition(id);if(!e)return;const token=++seqQ;try{
 const loaded=e.pageVolumes?null:await cachedQuran(e);if(token!==seqQ)return;
 quranPack=loaded;quranChoice=id;st.set(keys.q,id);await syncAdhMeaning();if(token!==seqQ)return;if(repaint)rerender();return true;
 }catch{if(token===seqQ&&repaint)rerender();}}
function group(g,type){return (cfg.layout[g]?.[type]||[]).map(i=>pack?.text[i]||null);}
function para(value,cls=''){const l=find(hisnChoice);return value?`<p class="${cls}" lang="${E(l.code)}" dir="${E(l.direction)}" translate="no">${E(value)}</p>`:'';}
function cardExtra(mode,id,readingText=x=>x){const d=cfg.decks[mode]?.[id]; if(!d?.i||hisnChoice==='ar')return '';return para(readingText(pack?.text[d.i-1]||null),'mshf-local-card-text');}
function extras(mode,id){return cfg.decks[mode]?.[id]?.x===true;}
const heldRepeatAudio=new Set(['body-wellbeing','salawat-general','tahleel-ten','daily-istighfar']);
const spoken=z=>String(z??'').normalize('NFKD').replace(/<[^>]*>/g,' ').replace(/ٱ/g,'ا').replace(/[ـ​-‏]/g,'').replace(/\p{M}/gu,'').replace(/\p{P}/gu,' ').trim().replace(/\s+/g,' ');
function cardAudioAllowed(mode,id,item){if(!['morning','evening'].includes(mode))return true;if(heldRepeatAudio.has(id))return false;const r=cfg.decks[mode]?.[id];return !r?.ar||typeof item?.text!=='string'||spoken(item.text)===spoken(r.ar);}
function cardItem(mode,id,item){const r=cfg.decks[mode]?.[id];if(!r?.ar||!item)return item;const result={...item,text:E(r.ar)};if(r.count){result.quantity=r.count;delete result.dailyNoFixedCount;}return result;}
function rebase(data,tally,surface){if(once)return;once=true;for(const mode of ['morning','evening']){const d=cfg.decks[mode];const ids=data[mode].filter(x=>!d[x]?.remove);data[mode]=ids.filter(x=>!d[x]?.x).concat(ids.filter(x=>d[x]?.x));}if(tally?.morning&&tally?.evening){const k='daily-istighfar',a=tally.morning[k],b=tally.evening[k];if(Number.isSafeInteger(b)&&b>0&&(!Number.isSafeInteger(a)||b>a))tally.morning[k]=b;delete tally.evening[k];}}
function selectUI(code,usingAndroid){const l=find(code);if(!l||!prefsRoute())return;uiChoice=code;st.set(keys.i,code);if(usingAndroid&&setApp)setApp(code==='en'?'en':'ar');return rerender();}
function localeList(el,kind,choose){const knob=document.createElement('button');knob.type='button';knob.className='mshf-language-switch';knob.id=`${kind}-chooser-toggle`;knob.setAttribute('aria-controls',`mshf-${kind}-chooser`);knob.setAttribute('aria-expanded','false');const isQ=kind==='meanings',isUI=kind==='interface';const l=(ar,en)=>uiChoice==='en'?en:ar;const title=isQ?l('لغة ترجمة معاني القرآن','Quran translation language'):isUI?l('لغة الواجهة','Interface language'):l('لغة نصوص الأذكار','Adhkar text language');knob.setAttribute('aria-label',title);knob.title=title;knob.innerHTML=isUI?E(title):globe;el.append(knob);const panel=document.createElement('section');panel.id=`mshf-${kind}-chooser`;panel.className='mshf-language-inline';panel.hidden=true;panel.setAttribute('aria-label',title);const field=document.createElement('input');field.type='search';field.placeholder=l('ابحث باسم اللغة','Search by language name');field.setAttribute('aria-label',field.placeholder);const rows=document.createElement('div');panel.append(field,rows);el.append(panel);const all=isQ?ready().map(x=>({code:x.id,native:uiChoice==='en'?x.nameEnglish:x.nameArabic,ar:x.nameArabic,english:x.nameEnglish,direction:uiChoice==='en'?'ltr':'rtl'})):isUI?cfg.locales:adhLocales;const cur=()=>isQ?quranChoice:isUI?uiChoice:hisnChoice;const start=['ar','en','fr','ur','id'];const order=x=>start.indexOf(x.code)<0?start.length:start.indexOf(x.code);const display=[...all].sort((a,b)=>order(a)-order(b));
function open(isOpen){panel.hidden=!isOpen;knob.setAttribute('aria-expanded',String(isOpen));if(isOpen){field.value='';paint();field.focus({preventScroll:true});}}
const searchName=(()=>{try{return new Intl.DisplayNames('en',{type:'language'});}catch{return null;}})();const aliases=x=>{const a=[x.code,x.native,x.ar,x.english||'',...(isQ&&edition(x.code)?.legacyFile?["انجليزي","إنجليزي","English","Saheeh International Noor Rowwad Hilali Khan".split(" ").find(v=>norm(x.english).includes(norm(v)))||""]:[])];if(!isQ&&searchName){try{a.push(searchName.of(x.code));}catch{}}return a.filter(Boolean);};
function paint(){const q=norm(field.value.trim());rows.replaceChildren(...display.filter(x=>aliases(x).some(v=>norm(v).includes(q))).map(l=>{const b=document.createElement('button');b.type='button';b.dataset.mshfLocale=l.code;b.className='mshf-language-row';const n=document.createElement('bdi');n.textContent=l.meaningOnly?(uiChoice==='en'?l.english:l.ar):l.native;n.dir=l.meaningOnly?(uiChoice==='en'?'ltr':'rtl'):l.direction;n.lang=isQ||l.meaningOnly?(uiChoice==='en'?'en':'ar'):l.code;n.translate=false;b.append(n);if(l.meaningOnly){const label=document.createElement('small');label.className='mshf-meaning-only';label.textContent=uiChoice==='en'?'Quran meanings only':'معاني الآيات فقط';b.append(label);}if(l.code===cur()){b.setAttribute('aria-current','true');const v=document.createElement('small');v.textContent=uiChoice==='en'?'Current':'الحالية';b.append(v);}b.onclick=()=>{open(false);knob.focus({preventScroll:true});void Promise.resolve(choose(l.code)).then(()=>document.getElementById(knob.id)?.focus({preventScroll:true}));};return b;}));if(!rows.childElementCount){const msg=document.createElement('p');msg.textContent=l('لا توجد نتائج','No results');rows.append(msg);}}
knob.onclick=()=>open(panel.hidden);field.oninput=paint;panel.onkeydown=ev=>{if(ev.key==='Escape'){open(false);knob.focus();}};}
function hub(el){if(!el||el.querySelector('#adhkar-chooser-toggle'))return;el.classList.add('mshf-language-top');localeList(el,'adhkar',selectHisn);}
function prefs(el,usingAndroid){if(!el||el.querySelector('#interface-chooser-toggle'))return;const section=document.createElement('section');section.className='card settings-card';section.id='mshf-interface-locale-settings';el.prepend(section);localeList(section,'interface',code=>selectUI(code,usingAndroid));if(!usingAndroid&&cfg.releaseNotesAr){const release=document.createElement('section');release.id='mshf-web-whats-new';release.className='card settings-card mshf-release-notes';release.setAttribute('aria-labelledby','mshf-web-whats-new-title');const h=document.createElement('h2');h.id='mshf-web-whats-new-title';h.textContent=uiChoice==='en'?"What's new":'ما الجديد';release.append(h);const lines=document.createElement('div');lines.lang='ar';lines.dir='rtl';lines.translate=false;for(const headline of cfg.releaseNotesAr.split('\n')){const p=document.createElement('p');p.textContent=headline;lines.append(p);}release.append(lines);section.after(release);}}
const textMemo=new WeakMap(), attrMemo=new WeakMap();let uiObserver=null;
const uiAttrs=['aria-label','aria-valuetext','placeholder','title','alt'];
const protectedText='[translate=no],.mshf-source,.mshf-user-text,.quran,.aya,.ayah,.basmalah,.quran-sample,.madina-reflow-ayah,.adh-text,.adh-heading h3,.adh-context p,.hisn-ar,.hisn-en,.mshf-local-card-text,.mshf-meaning-text,.madina-name,.madina-bookmark-card .tag,.surah-tafsir-verse,#tafsir-text,#tafsir-footnotes,.dhikr-phrase,.pil-body > [lang=ar],.pil-quran,.pil-fragment,.pil-example [lang=ar],[contenteditable],script,style,svg,pre,code';
const rtlContent='.quran,.basmalah,.adh-text,.adh-heading h3,.adh-context p,.surah-tafsir-verse,#tafsir-text,#tafsir-footnotes,.dhikr-phrase';
const arabic=/[؀-ۿݐ-ݿࢠ-ࣿ]/;
const mshfLocaleStrings=cfg.ui.en;
 const digits=v=>v.replace(/[٠-٩۰-۹]/g,n=>String(n.charCodeAt(0)-(n<='٩'?0x660:0x6f0))).replaceAll('٬',',').replaceAll('٫','.');
 const num='[0-9,.]+';
 const patterns=[];
 const pattern=(ar,en)=>patterns.push([new RegExp('^'+ar+'$','u'),en]);
 pattern('الجزء ('+num+')، (.*?)الحزب ('+num+')',(_,j,f,h)=>'Juz '+j+' · Hizb '+h+({'ربع ':' (first quarter)','نصف ':' (halfway)','ثلاثة أرباع ':' (three quarters)'}[f]||''));
 pattern('(مكية|مدنية) ([•·]) ('+num+') آية(?: • التلاوة: (.+))?',(_,t,p,n,r)=>`${t==='مكية'?'Meccan':'Medinan'} ${p} ${n} verses${r?' · Reciter: '+r:''}`);
 pattern('البطاقة ('+num+') من ('+num+')','Card $1 of $2');
 pattern('اختر تسجيلًا لتشغيل الصوت داخل مصحفي الشامل[.] ('+num+') من ('+num+') تسجيلًا متاحًا للتشغيل[.]','Choose a recording to play in Mushafi Al-Shamel. $1 of $2 recordings available.');
 pattern('أنجزت ('+num+') من ('+num+')','Completed $1 of $2');
 pattern('('+num+') من ('+num+')','$1 of $2');
 pattern('تمّ ('+num+') من ('+num+')','Complete: $1 of $2');
 pattern('('+num+') من ('+num+')([.،…]?)','$1 of $2$3');
 pattern('('+num+') من ('+num+')[.] اتصل بالإنترنت لحفظ الصفحات المتبقّية[.]','$1 of $2. Connect to save the remaining pages.');
 pattern('عدد القرّاء في القائمة: ('+num+')[.] تظهر التسجيلات المتاحة مع القراءات والأنواع كما يذكرها المصدر[.]','$1 reciters. Recordings are listed with readings and styles as provided by the source.');
 pattern('صور الصفحات المحفوظة: ('+num+') من 604[.]?(.*)',(_,n,t)=>`Saved page images: ${n} of 604.${t.trim()==='اتصل بالإنترنت لحفظ الصفحات المتبقّية.'?' Connect to save the remaining pages.':t.trim()==='…'?'':t}`);
 pattern('يجري حفظ صور الصفحات: ('+num+') من 604…','Saving page images: $1 of 604…');
 pattern('([0-9:]+) من ([0-9:]+)','$1 of $2');
 pattern('صفحة ('+num+') · جزء ('+num+')(.*)',(_,p,j,t)=>`Page ${p} · Juz ${j}${t.replace(' · الآية ',' · Verse ')}`);
 pattern('من صفحة ('+num+')','From page $1');
 pattern('من الآية ('+num+')','From verse $1');
 pattern('([0-9,.]+) (سورة|آية|قرّاء|تلاوة|مجلد|تلاوة محفوظة)',(_,n,t)=>`${n} ${{سورة:['surah','surahs'],آية:['verse','verses'],'قرّاء':['reciter','reciters'],تلاوة:['recitation','recitations'],مجلد:['folder','folders'],'تلاوة محفوظة':['saved recitation','saved recitations']}[t][n==='1'?0:1]}`);
 pattern('('+num+') قرّاء · ('+num+') تلاوة','$1 reciters · $2 recitations');
 pattern('الآيات ('+num+') إلى ('+num+')','Verses $1 to $2');
 pattern('التفسير مشترك للآيات من ('+num+') إلى ('+num+')','This commentary covers verses $1 to $2');
 pattern('ترتيبها في المصحف: ('+num+') · عدد الآيات: ('+num+') · تبدأ في صفحة ('+num+')[.]','Surah $1 · $2 verses · Starts on page $3.');
 pattern('(.*) · مكية','$1 · Meccan');pattern('(.*) · مدنية','$1 · Medinan');
 pattern('(.+?) · الآية ('+num+') · جزء ('+num+')',(_,s,a,j)=>`${inEnglish(s)} · Verse ${a} · Juz ${j}`);
 pattern('صفحات التحفيظ · رواية حفص · 604 صفحة · تابع القراءة من الصفحة ('+num+')','Memorization pages · Hafs · 604 pages · Continue from page $1');
 pattern('(.+) · الإخلاص، الآية 1',(_,font)=>`${inEnglish(font)} · Al-Ikhlas, verse 1`);
 pattern('آيات الصفحة ('+num+')','Verses on page $1');
 pattern('سجّل مرة واحدة: (.+)',(_,s)=>`Count one: ${inEnglish(s)}`);
 pattern('فهرس تلاوات الحرمين: ('+num+') تسجيلًا منشورًا[.] تُفتح صفحة التسجيل في المتصفح للتشغيل أو التحميل إن كان متاحًا[.]','Tilawat Al-Haramain archive: $1 published recordings. Open a recording in your browser to play or download it where available.');
 pattern('السور مرتّبة حسب المصحف وعددها ('+num+')[.] هذه نسخة مجمّعة، وليست تسجيلًا لكل ليلة[.]','Surahs are in Quran order ($1 total). This is a compilation, not a recording of each night.');
 pattern('رمضان ('+num+') هـ · ('+num+') م','Ramadan $1 AH · $2 CE');
 pattern('('+num+') إلى ('+num+')','$1 to $2');
 pattern('في الفهرس الأساسي: تسجيلات بعنوان واضح لكل ليالي التراويح \\((.+)\\) وليالي التهجد من 21 إلى (.+) \\((.+)\\)[.]','In the main archive, explicitly titled recordings cover all Taraweeh nights ($1) and Tahajjud nights 21 to $2 ($3).');
 pattern('الشفع والوتر بعنوان منفصل: (.+) ليلة[.] دعاء القنوت بعنوان منفصل: (.+) ليلة[.] يشير هذا العدد إلى الليالي التي لها تسجيل منفصل، ولا يدلّ على عدد الليالي التي أُقيمت فيها الصلاة أو قُرئ فيها الدعاء، ولا يثبت اكتمال تسجيل كل ركعة[.]','Separate titles: Shaf and Witr, $1 nights; Qunut supplication, $2 nights. Counts show nights with separate recordings, not when prayers or supplications took place or whether each prayer unit was recorded in full.');
 pattern('مختارات (.+) المحفوظة داخل التطبيق',(_,s)=>`In-app selections · ${inEnglish(s)}`);
 pattern('(.+?)، الآية (.+)',(_,name,a)=>`${inEnglish(name)}, verse ${a}`);
 pattern('(.+?) · الآية (.+)',(_,name,a)=>`${inEnglish(name)} · verse ${a}`);
 pattern('(.+?) · الآيات (.+)',(_,name,a)=>`${name} · verses ${a.replaceAll(' إلى ',' to ').replaceAll('،',',')}`);
 pattern('تجري تهيئة التلاوة المحمّلة: (.+)٪[.] أبقِ التطبيق مفتوحًا حتى يبدأ الصوت[.]','Preparing downloaded audio: $1%. Keep the app open until playback starts.');
 pattern('(.+) غير محفوظة على الجهاز[.] اتصل بالإنترنت لتشغيلها[.]','$1 is not saved on this device. Connect to play it.');
 pattern('تعذّر تشغيل (.+) بنفس التلاوة[.] حاول مجددًا[.]',"Couldn't play $1 with this recording. Try again.");
 pattern('اضغط «تشغيل» لاستئناف (.+)','Tap Play to resume $1');
 pattern('لا يتوفّر تسجيل لـ(.+) بنفس القارئ ونوع التلاوة[.]','No recording for $1 with the same reciter and style.');
 pattern('اكتمل تنزيل سورة (.+)[.] يمكنك الاستماع إليها دون اتصال[.]','Downloaded $1. You can listen offline.');
 pattern('تم تكرار الآية (.+) (?:مرة|مرات)[.]','Verse repeated $1 time(s).');
 pattern('عرض تسجيلات السنة \\((.+)\\)','Show season recordings ($1)');
 pattern('(.+) هـ · (.+) م','$1 AH · $2 CE');
 pattern('صفحة (.+)، (عرض نصي|عرض نصي مكبّر)',(_,p,t)=>`Page ${p}, ${inEnglish(t)}`);
 pattern('صفحة ('+num+') من مصحف المدينة، رواية حفص','Page $1 from the Madinah Mushaf, Hafs transmission');
 pattern('صفحة ('+num+') من مصحف المدينة','Page $1 from the Madinah Mushaf');
 const prefixes=[['صفحات مصحف المدينة · تابع القراءة من الصفحة','Madinah Mushaf pages · Continue from page'],['· تابع القراءة من الصفحة','· Continue from page'],['تابع قراءة','Continue reading'],['تُفتح الصفحة','Opening page'],['صورة قديمة محفوظة، صفحة','Previously saved image, page'],['التراجع عن آخر تكرار:','Undo last count:'],['تصفير العدّاد:','Reset counter:'],['نتائج البحث:','Search results:'],['إزالة الوسم','Remove tag'],['إيقاف مؤقت','Pause'],['مسح تنزيل','Delete download:'],['تشغيل','Play'],['تنزيل','Download'],['مسح','Delete'],['تفسير الآية','Tafsir for verse'],['رقم الصفحة:','Page:'],['عدد الآيات:','Verses:'],['ترتيبها في المصحف:','Surah order:'],['· عدد الآيات:','· Verses:'],['· تبدأ في صفحة','· Starts on page'],['الآية','Verse'],['الجزء','Juz'],['الحزب','Hizb'],['صفحة','Page'],['ليلة','Night'],['رمضان','Ramadan'],['· جزء','· Juz'],['· رقم الصفحة:','· Page:'],['· الآية','· Verse'],['جزء','Part'],['ص','p.']];
 function inEnglish(raw){
  const a=raw.trim();if(!a||!arabic.test(a))return raw;
  const d=digits(a);let e=mshfLocaleStrings[a]||mshfLocaleStrings[d];
  if(!e){
   for(const [re,out] of patterns)if(re.test(d)){e=d.replace(re,out);break;}
  }
  if(!e){
   for(const [ar,en] of prefixes){if(a===ar){e=en;break;}if(a.startsWith(ar+' ')){const suffix=d.slice(ar.length+1);e=en+' '+(/^سورة\s/.test(suffix)&&!suffix.includes('،')?inEnglish(suffix):suffix);break;}}
  }
  if(!e&&/^سورة\s/.test(a)){
   const name=a.replace(/^سورة\s+/,'');const surah=DATA.surahs.find(s=>norm(s.name)===norm(name));if(surah)e='Surah '+surah.en;
  }
  if(!e&&a.includes(' · ')){
   const p=a.split(' · '),q=p.map(s=>mshfLocaleStrings[s]||mshfLocaleStrings[digits(s)]||s);if(p.some((s,i)=>s!==q[i]))e=q.join(' · ');
  }
  if(!e&&/^\d[\d.,×%:–/\- ]*$/.test(d.replaceAll('٪','%')))e=d.replaceAll('٪','%');
  return e===undefined?raw:raw.replace(a,()=>e);
 }

const extraRules=[
 [/^اتنزّلت سورة (.+) — تشتغل أوفلاين ✓$/u,(_,name)=>`Downloaded ${name}. Available offline.`],
 [/^التسجيل مش متاح في (.+) بنفس القارئ ونوع التلاوة[.]$/u,(_,name)=>`No recording of ${name} is available with the same reciter and style.`],
 [/^(.+) · Al-Ikhlas, verse 1$/u,(_,font)=>`${inEnglish(font)} · Al-Ikhlas, verse 1`],
 [/^صفحات مصحف المدينة · كمّل من صفحة ([٠-٩0-9]+)$/u,(_,n)=>`Madinah Mushaf pages · Continue from page ${digits(n)}`],
 [/^كمّل (.+)$/u,(_,name)=>`Continue ${name}`],
 [/^\+?(السورة كاملة|العدّاد) · (.+)$/u,(_,label,n)=>`${inEnglish(label)} · ${inEnglish(n)}`],
 [/^تفسير الآية ([٠-٩0-9]+)$/u,(_,n)=>`Tafsir for verse ${digits(n)}`],
 [/^الملف ([٠-٩0-9]+)$/u,(_,n)=>`File ${digits(n)}`],
 [/^([٠-٩0-9]+) (?:آيات|آية)$/u,(_,n)=>`${digits(n)} ${digits(n)==='1'?'verse':'verses'}`]
];
function chrome(raw){if(!raw?.trim())return raw;const a=raw.trim(),m=cfg.ui[uiChoice]||{};let out=Object.hasOwn(m,a)?m[a]:uiChoice!=='en'&&Object.hasOwn(cfg.ui.ar,a)?cfg.ui.ar[a]:null;if(out)return raw.replace(a,()=>out);if(uiChoice!=='en'||!arabic.test(a))return raw;for(const [re,f] of extraRules)if(re.test(a))return raw.replace(a,()=>a.replace(re,f));return inEnglish(raw);}
function project(node,usingAndroid){if(node.nodeType===Node.TEXT_NODE){const el=node.parentElement;if(!el||el.closest(protectedText)||usingAndroid&&['ar','en'].includes(uiChoice)&&!el.closest('#mshf-quran-meanings,#mshf-interface-locale-settings,#mshf-adhkar-chooser'))return;const value=node.data,old=textMemo.get(node),ar=old?.projected===value?old.ar:value,newText=chrome(ar);if(newText!==ar)textMemo.set(node,{ar,projected:newText});else textMemo.delete(node);if(newText!==value)node.data=newText;return;}
 if(node.nodeType!==Node.ELEMENT_NODE)return;if(!usingAndroid&&node.matches(rtlContent)){if(!node.hasAttribute('lang'))node.lang='ar';if(!node.hasAttribute('dir'))node.dir='rtl';}if(usingAndroid&&['ar','en'].includes(uiChoice)&&!node.closest('#mshf-quran-meanings,#mshf-interface-locale-settings,#mshf-adhkar-chooser,#adhkar-chooser-toggle'))return;
 if(node.closest('[translate=no],.mshf-source,.mshf-user-text,script,style,pre,[contenteditable]'))return;let memo=attrMemo.get(node);for(const a of uiAttrs){const value=node.getAttribute(a);if(value===null){memo?.delete(a);continue;}const old=memo?.get(a),ar=old?.projected===value?old.ar:value,out=chrome(ar);if(out!==ar){if(!memo){memo=new Map;attrMemo.set(node,memo);}memo.set(a,{ar,projected:out});}else memo?.delete(a);if(out!==value)node.setAttribute(a,out);}}
function projectTree(root,usingAndroid){project(root,usingAndroid);if(root.nodeType!==Node.ELEMENT_NODE)return;const walker=document.createTreeWalker(root,NodeFilter.SHOW_ELEMENT|NodeFilter.SHOW_TEXT,{acceptNode(n){return n.nodeType===Node.ELEMENT_NODE&&n.matches('script,style,svg,template,pre,[translate=no]')?NodeFilter.FILTER_REJECT:NodeFilter.FILTER_ACCEPT;}});while(walker.nextNode())project(walker.currentNode,usingAndroid);}
function paintUI(root,usingAndroid){if(!root)return;const map=cfg.ui[uiChoice]||{};document.title=uiChoice==='en'?(usingAndroid?'Mushafi Al-Shamel':'Mushafi'):(usingAndroid?'مصحفي الشامل':'مصحفي');const l=Object.keys(map).length&&uiChoice!=='ar'?find(uiChoice):find('ar');document.documentElement.lang=l.code;document.documentElement.dir=l.direction;projectTree(root,usingAndroid);if(!uiObserver){uiObserver=new MutationObserver(records=>{for(const r of records){if(r.type==='childList'){for(const n of r.addedNodes)if(n.isConnected)projectTree(n,usingAndroid);}else if(r.target.isConnected)project(r.target,usingAndroid);}});uiObserver.observe(root,{subtree:true,childList:true,characterData:true,attributes:true,attributeFilter:uiAttrs});}}
function credits(){const english=uiChoice==='en';return `<details class="credits" id="mshf-translation-fonts"><summary>${english?'Fonts for Korean and Chinese':'خطوط عرض الكورية والصينية'}</summary><p><bdi translate="no">Noto Sans KR / Noto Sans SC</bdi> · <a href="language-assets/fonts/noto-cjk-OFL.txt" target="_blank" rel="noopener"><bdi translate="no">SIL Open Font License 1.1</bdi></a></p></details><details class="credits" id="hisn-5-sources"><summary>حصن المسلم، إصدار ٥٫٠</summary><p>سعيد بن علي بن وهف القحطاني · <a href="https://islamenc.com/ar/books/24" target="_blank" rel="noopener">موسوعة المحتوى الإسلامي</a> · <a href="https://docs.islamenc.com/terms/" target="_blank" rel="noopener">شروط استخدام النص الرقمي</a></p></details><details class="credits" id="hisn-5-editions"><summary>نسخ حصن المسلم</summary><ul>${sourcesLocales.filter(x=>x.url).map(x=>`<li><a href="${E(x.url)}" target="_blank" rel="noopener noreferrer"><bdi lang="${E(x.code)}" dir="${E(x.direction)}" translate="no">${E(x.native)}</bdi></a></li>`).join('')}</ul></details><details class="credits" id="kfg-edition-sources"><summary>ترجمات معاني القرآن</summary><ul>${cfg.quran.map(x=>`<li><bdi translate="no">${E(uiChoice==='en'?x.nameEnglish:x.nameArabic)}</bdi> · ${x.files.map((f,i)=>`<a href="${E(f.archivedPublisherPDF)}" target="_blank" rel="noopener">${x.files.length>1?'الملف '+(i+1):'ملف الناشر'}</a>`).join(' · ')}</li>`).join('')}</ul></details>`;}
let qs=1,qa=1,pageReader=null;
async function quranJump(s,a,id){if(!edition(id)?.legacyFile)return false;const ok=await selectQuran(id,false);if(!ok)return false;qs=s;qa=a;return true;}
function quranClose(){pageReader?.unmount();}const QURAN_PAGE=10;
function quranTop(){
 const el=document.querySelector('#mshf-quran-meanings');
 if(!el)return;
 let box=el.parentElement;
 while(box&&box!==document.body){const st=getComputedStyle(box);if(/(auto|scroll)/.test(st.overflowY)&&box.scrollHeight>box.clientHeight+4)break;box=box.parentElement;}
 if(box&&box!==document.body){const delta=el.getBoundingClientRect().top-box.getBoundingClientRect().top;box.scrollTop+=delta;}
 else{const y=el.getBoundingClientRect().top+(window.scrollY||0);window.scrollTo(0,y);}
}
function quranTopSoon(){try{quranTop();requestAnimationFrame(quranTop);setTimeout(quranTop,80);}catch(_){}}
function quranPageRange(DATA){const total=DATA.verses[qs-1].length;const start=Math.max(1,Math.min(qa,total));const end=Math.min(total,start+QURAN_PAGE-1);return {total,start,end};}
function quranView(DATA){
 const publisherEdition=edition(quranChoice);
 if(publisherEdition?.pageVolumes)return '<section id="mshf-quran-meanings" class="card"><header class="mshf-language-top"><h1>المصحف المترجم</h1></header><div id="mshf-publisher-pages"></div></section>';
 const s=qs,{total,start,end}=quranPageRange(DATA);
 const lang=quranPack?E(quranPack.p.language):'en',dir=quranPack?E(quranPack.p.direction):'ltr';
 const parts=[];
 for(let a=start;a<=end;a++){
  const txt=DATA.verses[s-1][a-1];const r=quranPack?.index.get(s+':'+a);
  const notes=[...(a===1?(quranPack?.p.chapterNotes?.[s]||[]):[]),...(r?.notes||[])];
  const chapterIntro=a===1?(quranPack?.p.chapterHeadings?.[s]||[]):[];
  const range=r?.publisherRange;
  parts.push(`<article class="mshf-meanings-verse" data-ayah="${s}:${a}"><p class="mshf-meanings-num">${E(String(a))}</p><p class="adh-text" lang="ar" dir="rtl" translate="no" data-immutable-ayah="${s}:${a}">${E(txt)}</p>${chapterIntro.length?`<details class="mshf-meaning-notes"><summary>مقدمة السورة</summary><p lang="${lang}" dir="${dir}" translate="no">${E(chapterIntro.join("\n"))}</p></details>`:''}${r?`${range?`<p class="mshf-meaning-range">الآيات ${E(range[0])} إلى ${E(range[1])}</p>`:''}<p class="mshf-meaning-text" lang="${lang}" dir="${dir}" translate="no">${E(r.text)}</p>${notes.length||(r.layoutNotes||[]).length?`<details class="mshf-meaning-notes"><summary>المزيد</summary>${(r.layoutNotes||[]).map(n=>`<p lang="${lang}" dir="${dir}" translate="no">${E(n.text)}</p>`).join('')}${notes.map(n=>`<p lang="${lang}" dir="${dir}" translate="no">${E(n.marker)}. ${E(n.text)}</p>`).join('')}</details>`:''}`:''}</article>`);
 }
 const nav=`<div class="mshf-meanings-nav"><button type="button" id="mshf-meanings-prev"${start<=1?' disabled':''}>السابق</button><bdi>الآيات ${E(String(start))}–${E(String(end))} من ${E(String(total))}</bdi><button type="button" id="mshf-meanings-next"${end>=total?' disabled':''}>التالي</button></div>`;
 return `<section id="mshf-quran-meanings" class="card"><style>#mshf-quran-meanings .mshf-meanings-page{display:flex;flex-direction:column;gap:14px}#mshf-quran-meanings .mshf-meanings-verse{border-block-start:1px solid var(--line,rgba(0,0,0,.12));padding-block-start:12px}#mshf-quran-meanings .mshf-meanings-verse:first-child{border-block-start:0;padding-block-start:0}#mshf-quran-meanings .mshf-meanings-num{display:inline-grid;place-items:center;min-inline-size:26px;block-size:26px;border-radius:999px;background:var(--accent-soft,rgba(45,112,83,.14));color:var(--accent,#2d7053);font-size:13px;font-weight:700;margin:0 0 6px}#mshf-quran-meanings .mshf-meanings-nav{display:flex;align-items:center;justify-content:space-between;gap:10px;margin-block-start:16px}#mshf-quran-meanings .mshf-meanings-nav button{min-height:44px;padding:0 16px;border-radius:12px;border:1px solid var(--line,rgba(0,0,0,.14));background:var(--card,#fff);font:inherit;font-weight:700;cursor:pointer}#mshf-quran-meanings .mshf-meanings-nav button:disabled{opacity:.4;cursor:default}</style><header class="mshf-language-top"><h1>المصحف المترجم</h1></header><label>السورة <select id="mshf-meanings-surah">${DATA.surahs.map((n,i)=>`<option value="${i+1}"${s===i+1?' selected':''}>${E(n.name)}</option>`).join('')}</select></label><div class="mshf-meanings-page">${parts.join('')}</div>${nav}</section>`;
}
function quranMount(DATA){const root=document.querySelector('#mshf-quran-meanings');if(!root)return;quranClose();localeList(root.querySelector('header'),'meanings',selectQuran);const pages=root.querySelector('#mshf-publisher-pages');if(pages){const selected=edition(quranChoice);void import(new URL('language-assets/publisher-pages.mjs',document.baseURI)).then(m=>{if(!pages.isConnected)return;pageReader=m;void m.mount(pages,selected);}).catch(()=>{if(pages.isConnected)pages.textContent='تعذّر فتح قارئ الصفحات. حاول مجددًا.';});return;}const sel=root.querySelector('#mshf-meanings-surah');if(sel)sel.onchange=e=>{qs=Number(e.target.value);qa=1;rerender();quranTopSoon();};const prev=root.querySelector('#mshf-meanings-prev');if(prev)prev.onclick=()=>{qa=Math.max(1,qa-QURAN_PAGE);rerender();quranTopSoon();};const next=root.querySelector('#mshf-meanings-next');if(next)next.onclick=()=>{const total=DATA.verses[qs-1].length;const nxt=qa+QURAN_PAGE;if(nxt<=total)qa=nxt;else if(qs<114){qs=qs+1;qa=1;}rerender();quranTopSoon();};}
function initialQuranEdition(surface){const current=edition(st.get(keys.q,''));if(current)return current.id;if(surface==='android'){const old=edition(st.get('qz:translation-edition-v1',''));if(old?.legacyFile)return old.id;}return 'english_saheeh';}function setup(d){rerender=d.render;prefsRoute=d.isPrefs;setApp=d.setApp;if(initial)return;uiChoice=find(st.get(keys.i,d.surface==='android'?d.migrate:'ar'))?.code||'ar';initial=Promise.all([selectHisn(st.get(keys.h,d.surface==='web'?d.migrate:'ar'),false),selectQuran(initialQuranEdition(d.surface),false)]).then(()=>{if(hisnChoice!=='ar'||quranChoice)rerender();});}
function webHub(m){const h=cfg.webHub;const English=uiChoice==='en';const above=English?h.titleAr.replace('الأذكار والأدعية','Adhkar and supplications').replace('اختر قسمًا لفتح أذكاره.','Choose a category to open its cards.'):h.titleAr;return `<div id="mshf-web-adh-breadcrumb" class="mshf-language-top"><button class="mshf-language-switch" type="button" onclick="go('home')">${English?'Home':'الرئيسية'}</button></div>${above}<div class="mshf-web-adh-grid adh-six-tiles mshf-adh-icons" aria-label="${English?'Adhkar and supplication categories':'أقسام الأذكار والأدعية'}">${h.nav.map(({id,ar,icon})=>`<button type="button" data-adh-mode="${id}">${icon}<span>${E(English?(cfg.ui.en[ar]||ar):ar)}</span></button>`).join('')}</div>`;}
function webSetup(modes,data,tally,DATA){const h=cfg.webHub;if(!h)return;for(const n of h.nav)modes[n.id]=n.ar;for(const [mode,rows] of Object.entries(h.groups)){modes[mode]=h.links[mode]?.ar||modes[mode];data[mode]=Object.keys(rows);for(const [id,entry] of Object.entries(rows)){if(data.entries[id])continue;const e={...entry};if(e.quranSlice){const [s,a,skip,last]=e.quranSlice;e.text=DATA.verses[s-1][a-1].split(' ').slice(skip,last??undefined).join(' ');}if(Array.isArray(e.text))e.text=e.text.slice();data.entries[id]=e;}tally[mode]={};}data.tawaf=[];tally.tawaf={};}
function webExtra(mode,draw,modes){const h=cfg.webHub,l=(a,e)=>uiChoice==='en'?e:a;if(!h)return '';if(mode==='tawaf')return h.html[l('ar','en')];const back=`<button type="button" data-adh-mode="${h.links[mode]?'selected-quran-index':'hub'}" class="back">${l('رجوع إلى الأقسام','Back to categories')}</button>`;if(mode==='selected-quran-index')return `<section>${back}<h2>${l('أدعية القرآن','Quranic supplications')}</h2><div class="mshf-web-adh-grid">${Object.entries(h.links).map(([id,v])=>`<button type="button" data-adh-mode="${id}">${E(l(v.ar,v.en))}</button>`).join('')}</div></section>`;if(Object.hasOwn(h.groups,mode))return `<section>${back}<h2>${E(l(modes[mode],cfg.ui.en[modes[mode]]||modes[mode]))}</h2>${Object.keys(h.groups[mode]).map(draw).join('')}</section>`;return '';}
function webPilgrimage(root,tally,tracks,label){if(!root)return;pilgrimageMeanings(root);for(const b of root.querySelectorAll('[data-pil-jump]'))b.onclick=()=>{const node=root.querySelector('#pil-group-'+b.dataset.pilJump);node?.scrollIntoView({block:'start'});node?.querySelector('h3')?.focus({preventScroll:true});};for(const b of root.querySelectorAll('[data-adh-save],[data-adh-share]'))b.remove();for(const b of root.querySelectorAll('[data-adh-play]'))if(!tracks[b.dataset.adhPlay])b.remove();for(const box of root.querySelectorAll('.adh-counter')){const b=box.querySelector('[data-adh-count]'),reset=box.querySelector('[data-adh-reset]'), val=box.querySelector('[data-adh-value]');if(!b||!val)continue;const n=tally[b.dataset.adhCount]||0,max=Number(box.dataset.counterMax)||null;val.textContent=label(n,max);b.disabled=!!max&&n>=max;if(reset)reset.hidden=!n;}}
window.MushafiLanguageStage={webHub,webSetup,webExtra,webPilgrimage,cardItem,cardAudioAllowed,chrome,uiChoice:()=>uiChoice,setup,rebase,cardExtra,extras,group,para,hisnChoice:()=>hisnChoice,hub,prefs,credits,quranView,quranMount,quranClose,quranJump,adhSurahMeanings,adhCardMeanings,pilgrimageMeanings,paintUI};
})();
