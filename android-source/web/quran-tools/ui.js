/* All searchable text stays local. Render provider text verbatim through textContent. */
const MushafiQuranTools=(()=>{
 const t=(ar,en)=>mlaunchT(ar,en), num=n=>t(ard(n),String(n));
 const source='https://quranenc.com', tanzil='https://tanzil.net/docs/text_license';
 const editions=[
  ['english_rwwad','1.0.22','مركز روّاد الترجمة','Rowwad Translation Center'],
  ['english_saheeh','1.1.2','مركز نور إنترناشيونال','Noor International Center'],
  ['english_hilali_khan','1.1.3','الهلالي وخان','Hilali and Khan']
 ];
 const options=editions.map(x=>x[0]);
 const label=k=>{const x=editions.find(y=>y[0]===k);return t(x[2],x[3]);};
 const readPref=()=>{try{const id=localStorage.getItem('qz:translation-edition-v1');if(options.includes(id))return id;}catch(_){}return options[0];};
 const pageSize=12, matchSize=20;
 let selected=readPref(), chapter=1, offset=0, jump=null, active=null;
 let scope='ar', query='', shown=matchSize, results=[], waiting=0, timer=0, scrollBack=null;
 const cache=new Map();
 function div(tag,cls,text){const el=document.createElement(tag);if(cls)el.className=cls;if(text!==undefined)el.textContent=text;return el;}
 const chapterLabel=s=>t(DATA.surahs[s-1].name,DATA.surahs[s-1].en);
 const header=(art,title,desc)=>`<button class="ml-back mglass-back" type="button" data-qt="back">${mlaunchI('arrow')}${t('رجوع','Back')}</button><header class="tools56-hero qt-hero">${mhomePic(art,'svg')}<div><h1 id="qt-title" tabindex="-1">${title}</h1><p>${desc}</p></div></header>`;
 const offline=()=>t('يعمل بدون إنترنت','Works offline');
 const editionOptions=()=>editions.map(([key,version,ar,en])=>`<option value="${key}">${t(ar,en)}</option>`).join('');
 function translationView(){return `<section class="tools56 qt" aria-labelledby="qt-title">${header('translate',t('المصحف المترجم','Translated Mushaf'),t('ترجمات معاني القرآن بالإنجليزية','English translations of the Quran’s meanings'))}
 <div class="qt-card qt-controls"><label for="qt-edition">${t('نسخة الترجمة','Translation edition')}</label><select id="qt-edition">${editionOptions()}</select>
 <div class="qt-pickers"><label for="qt-surah">${t('السورة','Surah')}<select id="qt-surah"></select></label><label for="qt-verse">${t('الآية','Verse')}<select id="qt-verse"></select></label></div></div>
 <p class="qt-status" id="qt-status" role="status"></p><div id="qt-page"></div><div id="qt-page-nav" class="qt-actions"></div></section>`;}
 function searchView(){return `<section class="tools56 qt" aria-labelledby="qt-title">${header('search',t('البحث في القرآن','Search the Quran'),offline())}
 <form id="qt-search" class="qt-card qt-controls"><label for="qt-query">${t('كلمة أو عبارة أو رقم آية','Word, phrase or verse reference')}</label>
 <div class="qt-search-row"><input id="qt-query" type="search" maxlength="120" autocomplete="off" enterkeyhint="search" dir="auto" placeholder="${t('الرحمن أو ٢:٢٥٥','e.g. mercy or 2:255')}"><button type="submit" class="qt-primary">${t('بحث','Search')}</button></div>
 <label for="qt-scope">${t('البحث في','Search in')}</label><select id="qt-scope"><option value="ar">${t('القرآن بالعربية','Arabic Quran')}</option><optgroup label="${t('الترجمات الإنجليزية','English translations')}">${editionOptions()}</optgroup></select>
 </form><p class="qt-status" id="qt-status" role="status"></p><div id="qt-results"></div><div class="qt-actions" id="qt-more"></div></section>`;}
 function sourcesView(){
  const versions=editions.map(([key,version,ar,en])=>`<li>${sourceLink(`${source}/en/browse/${key}`,t(ar,en))} · <bdi dir="ltr">v${version}</bdi></li>`).join('');
  return `<div class="credits" id="app-translation-credit">
    <p><b>${t('المصحف المترجم','Translated Mushaf')}:</b> ${sourceLink(source,'QuranEnc.com')}</p>
    <ul>${versions}</ul>
    <p>${sourceLink(`${source}/en/home/about/publishing`,t('شروط إعادة النشر','Republication terms'))}</p>
  </div><p class="credits" id="app-search-credit"><b>${t('فهرس البحث العربي','Arabic search index')}:</b> ${sourceLink('https://tanzil.net/docs/quran_text_types','Tanzil · Simple Clean 1.1')} · ${sourceLink(tanzil,t('رخصة النص','Text license'))}</p>`;
 }
 function rowsValid(ch){return Array.isArray(ch)&&ch.length===114&&ch.every((vs,i)=>Array.isArray(vs)&&vs.length===DATA.verses[i].length&&vs.every(x=>Array.isArray(x)&&x.length===2&&typeof x[0]==='string'&&x[0].length&&typeof x[1]==='string'));}
 function load(k){if(cache.has(k))return cache.get(k);
  const p=(async()=>{
   if(k==='ar'){
    const r=await fetch('quran-tools/quran-simple-clean.txt');if(!r.ok)throw Error('Search text unavailable');
    const text=(await r.text()).replace(/^\uFEFF/,'');if(!text.includes('Simple Clean, Version 1.1'))throw Error('Search version');
    const entries=[];for(const line of text.split(/\r?\n/)){if(!line.trim()||line.startsWith('#'))continue;
     const m=/^(\d{1,3})\|(\d{1,3})\|(.+)$/.exec(line);if(!m)throw Error('Search row');entries.push([+m[1],+m[2],m[3]]);
    }
   for(const [s,a,text] of entries){if(a===1&&s!==1&&s!==9&&!text.startsWith(entries[0][2]+' '))throw Error('Search basmalah metadata');}
    let i=0;const groups=DATA.verses.map((vs,s)=>vs.map((_,a)=>{const row=entries[i++];if(!row||row[0]!==s+1||row[1]!==a+1)throw Error('Search reference');return row[2];}));if(i!==entries.length)throw Error('Search count');return groups;
   }
   const row=editions.find(x=>x[0]===k);if(!row)throw Error('Edition unavailable');
   const r=await fetch(`quran-tools/${k}_v${row[1]}.json`);if(!r.ok)throw Error('Edition unavailable');
   const data=await r.json();if(data.version!==row[1]||typeof data.notice!=='string'||!rowsValid(data.chapters))throw Error('Edition validation');return data.chapters;
  })();cache.set(k,p);p.catch(()=>{if(cache.get(k)===p)cache.delete(k);});return p;
 }
 function err(status,cb){status.replaceChildren(t('تعذّر تحميل النص.','Could not load the text.'),' ',button(t('إعادة المحاولة','Retry'),cb));}
 function button(text,fn,cls){const b=div('button',cls,text);b.type='button';b.addEventListener('click',fn);return b;}
 function fillSelect(el,n,get){el.replaceChildren(...Array.from({length:n},(_,i)=>new Option(get(i+1),String(i+1))));}
 function verseText(s,a){const q=div('p','qt-verse-ar',DATA.verses[s-1][a-1]);q.dir='rtl';q.lang='ar';q.translate=false;return q;}
 function meaning(text){const p=div('p','qt-meaning',text);p.lang='en';p.dir='ltr';p.translate=false;return p;}
 function notes(text){const box=div('details','qt-notes'),title=div('summary','',t('هوامش الترجمة','Translation footnotes'));box.append(title,meaning(text));return box;}
 function card(s,a,contents,lookup=false){const el=div('article','qt-card qt-verse');el.tabIndex=-1;el.dataset.verse=`${s}:${a}`;
  const title=div('h2','qt-ref',lookup?`${chapterLabel(s)} · ${t(`سورة ${num(s)}، الآية ${num(a)}`,`Surah ${s}, verse ${a}`)}`:`${t('الآية','Verse')} ${num(a)}`);el.append(title,verseText(s,a));
  if(contents)el.append(meaning(contents[0]),...(contents[1]?[notes(contents[1])]:[]));return el;
 }
 function controlVerse(){const el=$('#qt-verse');if(!el)return;fillSelect(el,DATA.verses[chapter-1].length,num);el.value=String(jump||offset+1);}
 async function paintTranslation(){
  const view=$('#qt-page'), status=$('#qt-status'), nav=$('#qt-page-nav');if(!view||!status||!nav)return;
  const turn=++waiting, k=selected, s=chapter, first=offset+1, last=Math.min(offset+pageSize,DATA.verses[s-1].length), focus=jump;
  status.textContent=t('جارٍ تحميل الترجمة…','Loading translation…');view.replaceChildren();nav.replaceChildren();
  const ok=()=>turn===waiting&&view.isConnected&&cur.tab==='translation';
  try{const data=await load(k);if(!ok())return;
   const elements=[];for(let a=first;a<=last;a++)elements.push(card(s,a,data[s-1][a-1]));view.replaceChildren(...elements);
   status.textContent=t(`${chapterLabel(s)} · الآيات ${num(first)} إلى ${num(last)}`,`${chapterLabel(s)} · Verses ${first} to ${last}`);
   const goTo=(x,start)=>{chapter=x;offset=start;jump=null;$('#qt-surah').value=String(chapter);controlVerse();window.scrollTo({top:0,behavior:'instant'});void paintTranslation();};
   const prev=button(t('السابق','Previous'),()=>s===chapter&&goTo(first>1?s:s-1,first>1?Math.max(0,offset-pageSize):Math.floor((DATA.verses[s-2].length-1)/pageSize)*pageSize));prev.disabled=s===1&&first===1;
   const next=button(t('التالي','Next'),()=>s===chapter&&goTo(last<DATA.verses[s-1].length?s:s+1,last<DATA.verses[s-1].length?offset+pageSize:0));next.disabled=s===114&&last===DATA.verses[113].length;
   nav.append(prev,next);
   if(focus){const target=elements[focus-first];jump=null;if(target){target.scrollIntoView({block:'start',behavior:'instant'});target.focus({preventScroll:true});}}
  }catch(_){if(ok())err(status,()=>void paintTranslation());}
 }
 function remember(k){selected=k;try{localStorage.setItem('qz:translation-edition-v1',k);}catch(_){} }
 function translateAt(s,a,k){if(!mshfValidAyah(s,a)||!options.includes(k))return;chapter=s;offset=Math.floor((a-1)/pageSize)*pageSize;jump=a;remember(k);go('translation');}
 const digit=s=>s.replace(/[٠-٩۰-۹]/g,x=>String(x.charCodeAt(0)&15));
 const arNorm=s=>digit(s.normalize('NFC')).replace(/[\p{M}\u0640]/gu,'').replace(/[أإآٱ]/g,'ا').replace(/ى/g,'ي').replace(/[^\p{L}\p{N}]+/gu,' ').trim();
 const enNorm=s=>s.toLowerCase().normalize('NFD').replace(/\p{M}/gu,'').replace(/\[\d+\]/g,'').replace(/[^\p{L}\p{N}]+/gu,' ').trim();
 const ref=s=>/^\s*(\d{1,3})\s*[:：/]\s*(\d{1,3})\s*$/u.exec(digit(s));
 const match=(hay,needle)=>` ${hay} `.includes(` ${needle} `);
 const index=new Map();
 function searchIndex(k,data){
  if(!index.has(k))index.set(k,data.map((vs,s)=>vs.map((row,a)=>{
   if(k!=='ar')return [enNorm(row[0])];
   // The download prepends an unnumbered basmalah at 112 surah openings.
   // Exclude that prefix from matching verse 1; leave the source file and display intact.
   const numbered=a===0&&s!==0&&s!==8?row.slice(data[0][0].length+1):row;
   return [arNorm(numbered),arNorm(DATA.verses[s][a])];
  })));return index.get(k);
 }
 function paintMatches(target){
  const list=$('#qt-results'),more=$('#qt-more');if(!list||!more)return;
  const oldCount=list.childElementCount;const k=scope;const items=results.slice(oldCount,target).map(([s,a,text])=>{
   const c=card(s,a,text,true), actions=div('div','qt-actions');
   const record=()=>{scrollBack={y:window.scrollY,s,a};};
   actions.append(button(t('افتح الآية','Open verse'),()=>{record();void openSurah(s,a);},'qt-primary'));
   if(k!=='ar')actions.append(button(t('افتح في الترجمة','Open in translation'),()=>{record();translateAt(s,a,k);}));
   c.append(actions);return c;
  });list.append(...items);more.replaceChildren();
  if(target<results.length)more.append(button(t('عرض مزيد من النتائج','Show more results'),()=>{shown+=matchSize;paintMatches(shown);itemsVisible(target);},'qt-primary'));
 }
 function itemsVisible(i){const el=$('#qt-results')?.children[i];if(el){el.scrollIntoView({block:'start',behavior:'instant'});el.focus({preventScroll:true});}}
 async function runSearch(restore){
  clearTimeout(timer);const turn=++waiting,k=scope,q=query.trim();
  const view=$('#qt-results'),status=$('#qt-status'),more=$('#qt-more');if(!view||!status||!more)return;
  results=[];view.replaceChildren();more.replaceChildren();
  const number=ref(q), needle=(k==='ar'?arNorm:enNorm)(q);let validRef=false;
  if(number&&!mshfValidAyah(+number[1],+number[2])){status.textContent=t('رقم السورة أو الآية غير صحيح.','That surah or verse number is not valid.');return;}
  if(number)validRef=true;
  if(!q||!needle){status.textContent=t('اكتب كلمة أو عبارة للبحث، أو رقم السورة والآية مثل ٢:٢٥٥.','Enter a word or phrase, or a reference like 2:255.');return;}
  if(!validRef&&(k==='ar'?!/\p{Script=Arabic}/u.test(needle):!/[a-z]/u.test(needle))){status.textContent=k==='ar'?t('اكتب عبارة بالعربية أو اختر إحدى الترجمات الإنجليزية.','Type an Arabic phrase or choose an English edition.'):t('اكتب عبارة بالإنجليزية أو اختر القرآن بالعربية.','Type an English phrase or choose Arabic Quran.');return;}
  status.textContent=t('جارٍ البحث…','Searching…');const ok=()=>turn===waiting&&view.isConnected&&cur.tab==='find';
  try{const data=(k==='ar'&&validRef)?null:await load(k);if(!ok())return;
   if(validRef){const s=+number[1],a=+number[2];results=[[s,a,k==='ar'?null:data[s-1][a-1]]];}
   else searchIndex(k,data).forEach((vs,s)=>vs.forEach((many,a)=>{if(many.some(hay=>match(hay,needle)))results.push([s+1,a+1,k==='ar'?null:data[s][a]]);}));
   status.textContent=results.length?t(`النتائج: ${num(results.length)}`,`${results.length} ${results.length===1?'result':'results'}`):t('لم نجد نتائج مطابقة. جرّب عبارة أقصر.','No matches. Try a shorter phrase.');
   paintMatches(shown);
   if(restore){const el=view.querySelector(`[data-verse="${restore.s}:${restore.a}"] button`);window.scrollTo({top:restore.y,behavior:'instant'});el?.focus({preventScroll:true});}
  }catch(_){if(ok())err(status,()=>void runSearch(null));}
 }
 function painted(tab){
  const was=active;active=tab;++waiting;clearTimeout(timer);
  if(!['translation','find'].includes(tab))return;
  if(was!==tab)$('#qt-title').focus({preventScroll:true});
  if(tab==='translation'){
   $('#qt-edition').value=selected;const select=$('#qt-surah');fillSelect(select,114,s=>`${num(s)} · ${chapterLabel(s)}`);select.value=String(chapter);controlVerse();void paintTranslation();
  }else{const restore=scrollBack;scrollBack=null;$('#qt-query').value=query;$('#qt-scope').value=scope;void runSearch(restore);}
 }
 function start(){
  document.addEventListener('click',e=>{if(e.target.closest?.('[data-qt=back]'))internalBack(()=>go('launcher'));});
  document.addEventListener('submit',e=>{if(e.target.id!=='qt-search')return;e.preventDefault();query=$('#qt-query').value;shown=matchSize;void runSearch(null);});
  document.addEventListener('input',e=>{if(e.target.id!=='qt-query')return;query=e.target.value;shown=matchSize;scrollBack=null;clearTimeout(timer);++waiting;$('#qt-results').replaceChildren();$('#qt-more').replaceChildren();$('#qt-status').textContent='';timer=setTimeout(()=>void runSearch(null),240);});
  document.addEventListener('change',e=>{const el=e.target;
   if(el.id==='qt-edition'&&options.includes(el.value)){remember(el.value);void paintTranslation();}
   else if(el.id==='qt-surah'&&validSurah(+el.value)){chapter=+el.value;offset=0;jump=null;controlVerse();void paintTranslation();}
   else if(el.id==='qt-verse'&&mshfValidAyah(chapter,+el.value)){jump=+el.value;offset=Math.floor((jump-1)/pageSize)*pageSize;void paintTranslation();}
   else if(el.id==='qt-scope'&&['ar',...options].includes(el.value)){scope=el.value;shown=matchSize;void runSearch(null);}
  });
 }
 return {translationView,searchView,sourcesView,painted,start};
})();
