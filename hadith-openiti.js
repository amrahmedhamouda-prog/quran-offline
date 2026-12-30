(() => {
'use strict';
const cfg=Object.freeze({bukhari:{title:'صحيح البخاري',en:'Sahih al-Bukhari'},muslim:{title:'صحيح مسلم',en:'Sahih Muslim'}});
const tr=(a,b)=>document.documentElement.lang==='en'?b:a;
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
// Display digits only; keep exact source numbers, IDs, and punctuation intact.
const latinDigits='0123456789', arabicDigits='٠١٢٣٤٥٦٧٨٩';
const digits=x=>{
 const target=tr(arabicDigits,latinDigits);
 return String(x).replace(/[0-9٠-٩۰-۹]/g,ch=>target[ch.charCodeAt(0)-(ch<='9'?48:ch<='٩'?0x660:0x6f0)]);
};
const sectionTitle=s=>String(s).replace(/^(\s*)([0-9٠-٩۰-۹]+)(?=\s|$)/,(_,space,n)=>space+digits(n));
const pack='hadith-openiti/';let cached, last;
async function get(path){const r=await fetch(pack+path);if(!r.ok)throw Error('Missing local hadith asset');return r.json();}
async function load(path){if(last?.path===path)return last.data;const data=await get(path);last={path,data};return data;}
const state={bukhari:{chapter:1,pos:0},muslim:{chapter:0,pos:0}};
function back(name,ar,en){return `<button class="ml-back mglass-back" type="button" data-ml-go="${name}">${mlaunchI('arrow')}${tr(ar,en)}</button>`;}
function shell(backButton,title,desc,html=''){return `<section class="ml-shell mglass-shell mch-shell" aria-labelledby="mch-title">${backButton}<header class="ml-hero" data-kind="hadith">${desc?`<span>${desc}</span>`:''}<h1 id="mch-title" tabindex="-1">${title}</h1></header>${html}</section>`;}
const shortcuts=[["bukhari", 1, "باب بدء الوحي", "Beginning of revelation"], ["muslim", 0, "مقدمة الإمام مسلم", "Imam Muslim’s introduction"], ["bukhari", 3, "كتاب العلم", "Book of knowledge"], ["muslim", 4, "كتاب الصلاة", "Book of prayer"], ["bukhari", 13, "كتاب مواقيت الصلاة", "Prayer times"], ["muslim", 13, "كتاب الصيام", "Book of fasting"]];
const sectionCounts={"bukhari": 101, "muslim": 55};
const bookLabel=id=>tr(cfg[id].title,cfg[id].en);
const bookArt=id=>{const c=id==='bukhari'?'#1b503c':'#455676'; const d=id==='bukhari'?'#2d7053':'#566b97'; return `<svg class="mch-cover" viewBox="0 0 110 105" aria-hidden="true" focusable="false"><defs><linearGradient id="mch-cover-${id}" x1="0" x2="1" y1="0" y2="1"><stop stop-color="${d}"/><stop offset="1" stop-color="${c}"/></linearGradient></defs><ellipse cx="54" cy="93" rx="43" ry="7" fill="#163a2e" opacity=".13"/><path d="M29 21c1-5 5-8 11-8h47v68H37a8 8 0 0 0 0 16h48v-6H37a2 2 0 0 1 0-4h49l4-5V11H39c-8 0-14 5-14 13v65c0 5 4 8 7 8" fill="#344d42"/><path d="M36 81h49l3 3v7H36a5 5 0 0 1 0-10Z" fill="#f4e8cd"/><path d="M34 17h55v63H34a9 9 0 0 0-8 6V25a8 8 0 0 1 8-8Z" fill="url(#mch-cover-${id})"/><path d="M37 20v59m6-56h40v51H43z" stroke="#e7c98a" opacity=".77" fill="none"/><path d="M63 34l4 6 7 3-6 5 1 7-6-3-6 3 1-7-6-5 7-3Z" fill="none" stroke="#efcf87" stroke-width="1.7"/><path d="M52 63h22M56 66h14M39 85h45m-45 3h42" stroke="#e4bf76" opacity=".82"/></svg>`;};
function hub(){if(trOpen)return trView();return shell(back('launcher','الرئيسية','Home'),tr('الأحاديث النبوية','Prophetic Hadith'),'',`<div class="mch-two-books" aria-label="${tr('كتب الأحاديث','Hadith collections')}">${Object.keys(cfg).map(id=>`<button type="button" class="mch-book-cover" data-ml-go="hadith-${id}">${bookArt(id)}<strong>${bookLabel(id)}</strong><span>${tr('فتح الفهرس','Open index')}</span></button>`).join('')}${trCards()}</div>`);}

const picker=(c,info)=>`<label class="mch-picker"><span>${tr('الكتاب أو الباب الرئيسي','Book or main section')}</span><select class="mch-select" dir="rtl">${info.sections.map((x,i)=>`<option value="${i}"${i===c?' selected':''}>${esc(sectionTitle(x.title))}</option>`).join('')}</select></label>`;
const pager=(i,total)=>`<div class="mch-pager"><button data-mch-flip="-1" type="button"${i===0?' disabled':''}>› ${tr('السابق','Previous')}</button><span class="mch-position" aria-live="polite">${tr('جزء العرض','Display part')} <bdi dir="ltr">${digits(i+1)} / ${digits(total)}</bdi></span><button data-mch-flip="1" type="button"${i+1>=total?' disabled':''}>${tr('التالي','Next')} ‹</button></div>`;
const position=block=>block.page?`${tr('ج','vol.')} ${digits(block.page[0])} · ${tr('ص','p.')} ${digits(block.page[1])}`:'';
function material(blocks,removeNumber=false){return blocks.map(b=>{
 if(b.kind==='major'||b.kind==='heading')return `<h3 class="mch-subhead">${esc(b.text)}</h3>`;
 const text=removeNumber?b.text.replace(/^\d+\s+/,''):b.text;
 return `<p class="mch-paragraph">${esc(text)}</p>`;
 }).join('');}
function cardHtml(card,id){
 const opening=card.type==='opening';
 const label=card.type==='hadith'?(card.irregular?tr('ترقيم غير منتظم في المصدر','Irregular numbering in source'):tr('حديث رقم','Hadith no.')):opening?(id==='muslim'?tr('مقدمة الإمام مسلم','Imam Muslim’s introduction'):tr('افتتاح صحيح البخاري','Opening of Sahih al-Bukhari')):tr('نص غير مرقّم في المصدر','Unnumbered source text');
 const n=card.number?` <bdi dir="ltr">${esc(digits(card.number))}</bdi>`:'';
 const note=card.context?.length?`<details class="mch-context"><summary>${tr('عنوان الباب والسياق السابق في المصدر','Chapter title and preceding source context')}</summary>${material(card.context)}</details>`:'';
 const content=`${note}${material(card.blocks,card.type==='hadith')}${card.irregular?`<p class="mch-source-warning">${tr('أُبقي الرقم كما نُشر؛ لم يُفصل أو يُعد ترقيمه.','The number is displayed as published; no replacement number was assigned.')}</p>`:''}`;
 if(opening)return `<article class="card mch-paper" data-mch-type="opening"><div class="mch-card-top"><strong class="mch-badge" dir="${tr('rtl','ltr')}" lang="${tr('ar','en')}">${label}</strong></div>${content}</article>`;
 const text=card.blocks[0].text, start=text.indexOf(' * '), excerpt=card.type==='hadith'&&start>=0?text.slice(start+3).split(/\s+/).slice(0,12).join(' '):'';
 return `<details class="mch-item" data-mch-type="${card.type}" name="mushafi-hadith-list"><summary><span class="mch-row-heading"><strong class="mch-hadith-label" dir="${tr('rtl','ltr')}" lang="${tr('ar','en')}"><span>${label}</span>${n}</strong>${excerpt?`<span class="mch-excerpt">${esc(excerpt)}</span>`:''}</span><span class="mch-chevron" aria-hidden="true">⌄</span></summary><div class="mch-expanded">${content}</div></details>`;
}
async function view(id){
 const book=cfg[id];if(!book)return hub();const previous=back('hadith','الأحاديث النبوية','Prophetic Hadith');
 try{
  cached??=await get('index.json');const info=cached.find(a=>a.id===id);if(!info)throw Error('Unknown local edition');
  const {chapter,pos}=state[id],section=info.sections[chapter];
  const cards=await load(`${id}-${chapter}-${pos}.json`);
  const p=pager(pos,Math.ceil(section.cards/section.size));
  return shell(previous,tr(book.title,book.en),'',`${picker(chapter,info)}${Math.ceil(section.cards/section.size)>1?p:''}<div class="mch-list" dir="rtl" lang="ar" translate="no">${cards.map(card=>cardHtml(card,id)).join('')}</div>${Math.ceil(section.cards/section.size)>1?p:''}`);
 }catch{return shell(previous,tr(book.title,book.en),'',`<p class="note">${tr('لم يتم فتح بيانات هذه الطبعة.','Unable to open this edition.')}</p>`);}
}
function bind(route){if(route==='hadith'){document.querySelectorAll('[data-mch-shortcut]').forEach(btn=>{btn.onclick=()=>{const id=btn.dataset.mchShortcut,i=Number(btn.dataset.mchSection);if(cfg[id]&&shortcuts.some(([k,c])=>k===id&&c===i))state[id]={chapter:i,pos:0};};});return;}const id=route.slice(7);if(!cfg[id])return;
 const select=document.querySelector('.mch-select');if(!select)return;
 const info=cached.find(b=>b.id===id);
 select.onchange=()=>{const i=Number(select.value);if(!Number.isInteger(i)||i<0||i>=info.sections.length)return;state[id]={chapter:i,pos:0};void render().then(()=>document.querySelector('.mch-select')?.focus({preventScroll:true}));};
 document.querySelectorAll('[data-mch-flip]').forEach(btn=>btn.onclick=()=>{
  const s=state[id],p=s.pos+Number(btn.dataset.mchFlip),section=info.sections[s.chapter];
  if(!Number.isInteger(p)||p<0||p>=Math.ceil(section.cards/section.size))return;s.pos=p;
  void render().then(()=>{document.querySelector('.mch-pager')?.scrollIntoView({block:'center'});});
 });

}
/* Item 12 — «أحاديث مختارة مترجمة»: HadeethEnc selections, one downloadable pack per language.
   The packs live outside the app file: nothing is bundled, each language is fetched once on request and
   kept on the device, and the list works offline for languages already downloaded. */
let trOpen=false,trLang=null,trBusy='',trNote='';
let trLangs=null,trSaved=null,trLoading=false;
const TR_API='https://hadeethenc.com/api/v1/';
const TR_PICK=40;
const trPackKey=code=>'hadith-tr/'+code;
const trLangKey='hadith-tr/_languages';
async function trFetch(path){
 const r=await fetch(TR_API+path,{credentials:'omit'});
 if(!r.ok)throw Error('http '+r.status);
 return r.json();
}
async function trPack(code){
 const v=await idbGet(trPackKey(code));
 return Array.isArray(v?.items)&&v.items.length?v:null;
}
async function trLoad(){
 if(trLoading)return;
 trLoading=true;
 try{
  const saved=await idbGet(trLangKey);
  if(saved&&Array.isArray(saved.langs)&&saved.langs.length&&saved.at&&Date.now()-saved.at<30*864e5)trLangs=saved.langs;
  else{trLangs=await trFetch('languages/');void idbPut(trLangKey,{at:Date.now(),langs:trLangs});}
  const keys=await idbKeys();
  trSaved=new Set((keys||[]).filter(k=>typeof k==='string'&&k.startsWith('hadith-tr/')&&k!=='hadith-tr/_languages').map(k=>k.slice(10)));
 }catch(e){trLangs=trLangs||[];}
 trLoading=false;
 if(trOpen)void render();
}
async function trDownload(code){
 if(trBusy)return;
 trBusy=code;trNote='';void render();
 try{
  const roots=await trFetch('categories/roots/?language='+encodeURIComponent(code));
  const ids=[];
  for(const root of (Array.isArray(roots)?roots:[]).slice(0,6)){
   const list=await trFetch('hadeeths/list/?language='+encodeURIComponent(code)+'&category_id='+encodeURIComponent(root.id)+'&page=1&per_page=8');
   for(const row of (list&&list.data)||[]){const id=row&&row.id?String(row.id):'';if(id&&ids.indexOf(id)<0)ids.push(id);}
   if(ids.length>=TR_PICK)break;
  }
  const items=[];
  for(const id of ids.slice(0,TR_PICK)){
   const one=await trFetch('hadeeths/one/?language='+encodeURIComponent(code)+'&id='+encodeURIComponent(id)+'&safety=0');
   if(one&&one.hadeeth)items.push({id:String(one.id||id),title:one.title||'',text:one.hadeeth,attribution:one.attribution||'',grade:one.grade||''});
  }
  if(!items.length)throw Error('empty');
  await idbPut(trPackKey(code),{at:Date.now(),code,items});
  trSaved=trSaved||new Set();trSaved.add(code);
  trNote=tr('تم تنزيل '+digits(items.length)+' حديثًا.','Downloaded '+items.length+' hadiths.');
 }catch(e){
  trNote=tr('لم يكتمل التنزيل. تحقّق من الاتصال ثم حاول مجددًا.','The download did not finish. Check your connection and try again.');
 }
 trBusy='';void render();
}
function trBookArt(){
 const d='#2f7f77', c='#1d5a55';
 return `<svg class="mch-cover" viewBox="0 0 110 105" aria-hidden="true" focusable="false"><defs><linearGradient id="mch-cover-tr" x1="0" x2="1" y1="0" y2="1"><stop stop-color="${d}"/><stop offset="1" stop-color="${c}"/></linearGradient></defs><ellipse cx="54" cy="93" rx="43" ry="7" fill="#163a2e" opacity=".13"/><path d="M29 21c1-5 5-8 11-8h47v68H37a8 8 0 0 0 0 16h48v-6H37a2 2 0 0 1 0-4h49l4-5V11H39c-8 0-14 5-14 13v65c0 5 4 8 7 8" fill="#344d42"/><path d="M36 81h49l3 3v7H36a5 5 0 0 1 0-10Z" fill="#f4e8cd"/><path d="M34 17h55v63H34a9 9 0 0 0-8 6V25a8 8 0 0 1 8-8Z" fill="url(#mch-cover-tr)"/><path d="M37 20v59m6-56h40v51H43z" stroke="#e7c98a" opacity=".77" fill="none"/><path d="M60 33h12M60 39h12M60 45h9M52 56h24M52 62h24M52 68h16" stroke="#efcf87" stroke-width="1.7" stroke-linecap="round"/><path d="M39 85h45m-45 3h42" stroke="#e4bf76" opacity=".82"/></svg>`;
}
function trCards(){
 return `<button type="button" class="mch-book-cover mch-tr-cover" onclick="MushafiOpenITI.trOpen()">${trBookArt()}<strong>${tr('أحاديث مختارة مترجمة','Selected translated hadith')}</strong><span>${tr('كل لغة تُنزَّل وحدها','Each language downloads on its own')}</span></button>`;
}
function trLangRow(lang){
 const code=lang.code,native=lang.native||code,have=!!(trSaved&&trSaved.has(code));
 const busy=trBusy===code;
 const action=have
  ?`<button type="button" class="mch-tr-open" onclick="MushafiOpenITI.trOpenLang('${code}')">${tr('فتح','Open')}</button>`
  :`<button type="button" class="mch-tr-get" onclick="MushafiOpenITI.trDownload('${code}')"${busy?' disabled':''}>${busy?tr('يُنزّل…','Downloading…'):tr('تنزيل','Download')}</button>`;
 return `<div class="mch-tr-row${have?' have':''}"><span class="mch-tr-name"><bdi>${esc(native)}</bdi><small>${esc(code)}${have?' · '+tr('محفوظ','saved'):''}</small></span>${action}</div>`;
}
function trView(){
 const head=`<button type="button" class="ml-back mglass-back" onclick="MushafiOpenITI.trClose()">${mlaunchI('arrow')}${tr('الأحاديث النبوية','Prophetic Hadith')}</button>`;
 if(trLang){
  const code=trLang;
  return shell(`<button type="button" class="ml-back mglass-back" onclick="MushafiOpenITI.trCloseLang()">${mlaunchI('arrow')}${tr('اللغات','Languages')}</button>`,tr('أحاديث مختارة','Selected hadith'),tr('مختارات موسوعة الأحاديث النبوية','Selections from the Hadith Encyclopedia'),`<div id="mch-tr-pack"><p class="note">${tr('يُقرأ المحفوظ…','Reading the saved pack…')}</p></div>`);
 }
 const langs=trLangs||[];
 const body=langs.length
  ?`<div class="mch-tr-list">${langs.map(trLangRow).join('')}</div>`
  :`<p class="note">${trLoading?tr('يُجلب عدد اللغات…','Fetching the language list…'):tr('تعذّر جلب اللغات. تحقّق من الاتصال ثم افتح القسم مجددًا.','The language list could not be fetched. Check your connection and open the section again.')}</p>`;
 return shell(head,tr('أحاديث مختارة مترجمة','Selected translated hadith'),tr('مختارات موسوعة الأحاديث النبوية، لغةً لغة','Hadith Encyclopedia selections, one language at a time'),`${trNote?`<p class="note" role="status">${esc(trNote)}</p>`:''}${body}`);
}
async function trPaintPack(){
 const host=document.getElementById('mch-tr-pack');
 if(!host||!trLang)return;
 const pack=await trPack(trLang);
 if(!host.isConnected||!trLang)return;
 if(!pack){host.innerHTML=`<p class="note">${tr('لم يُعثر على المحفوظ. نزّل اللغة من جديد.','The saved pack was not found. Download the language again.')}</p>`;return;}
 host.innerHTML=pack.items.map(it=>`<article class="card mch-tr-card"><h3>${esc(it.title)}</h3><p>${esc(it.text)}</p><p class="mch-tr-meta">${[it.attribution,it.grade].filter(Boolean).map(esc).join(' · ')}</p></article>`).join('');
}
function trOpenView(){trOpen=true;trLang=null;trNote='';void render();if(!trLangs)void trLoad();}
function trCloseView(){trOpen=false;trLang=null;trNote='';void render();}
function trOpenLang(code){trLang=code;void render().then(()=>void trPaintPack());}
function trCloseLang(){trLang=null;void render();}

window.MushafiOpenITI={hub,view,bind,digits,trOpen:trOpenView,trClose:trCloseView,trOpenLang,trDownload,trCloseLang};
})();
