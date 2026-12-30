import {verseRules,GROUP} from './rules.js';
import {SURAHS} from './surahs.js';
import {GUIDE,COLOR_LABELS} from './guide.js';
import {parseTanzil,ayahParts,TANZIL_SHA} from './edition.js';
const $=id=>document.getElementById(id); const digits=new Intl.NumberFormat('ar-SA',{useGrouping:false});const ar=n=>digits.format(n);
const path=new URL('../offline/tanzil-uthmani-1.1.txt',import.meta.url);const sha=TANZIL_SHA;const cacheName='mushafi-tajweed-tanzil-'+sha;const limit=12;
const supports=typeof window.Highlight==='function'&&typeof CSS.highlights?.set==='function';
if(new URL(location.href).searchParams.get('theme')==='night')document.documentElement.dataset.theme='night';
let screen='home',guideFrom='home';
let current=1,start=0,content=null,enabled=true,knownSaved=false,loading=false; const el=$('surah');
for(const s of SURAHS){const o=document.createElement('option');o.value=s.n;o.textContent=`${ar(s.n)}. ${s.name}`;el.append(o);}
function page(p){screen=p;for(const name of ['home','reader','guide'])$(name).hidden=name!==p;try{window.parent.postMessage({type:'mushafi-tajweed-view',view:p},location.origin);}catch{};try{window.parent.document.querySelector('#tj-app')?.scrollIntoView({block:'start'});}catch{};$(p==='home'?'home-title':p+'-title').focus({preventScroll:true});if(p!=='reader')clearHighlights();}
function clearHighlights(){if(supports)for(const k of Object.keys(GROUP))CSS.highlights.delete('tj-'+k);}
function buttonState(){ if(!loading){$('download').firstChild.textContent=knownSaved?'فتح القراءة ':'تنزيل نصّ التجويد الملوّن ';} }
async function check(api){const bytes=await api.arrayBuffer();const actual=Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',bytes)),x=>x.toString(16).padStart(2,'0')).join('');if(actual!==sha)throw Error('INVALID_DIGEST'); const string=new TextDecoder('utf-8',{fatal:true}).decode(bytes);const map=parseTanzil(string);return {map,bytes};}
async function open(){if(loading)return;loading=true;$('download').disabled=true;$('status').textContent='جارٍ التحقق من نسخة النص…';try{
 let store=typeof caches!=='undefined'?await caches.open(cacheName):null;
 let res=await store?.match(path);
 if(res){try{content=(await check(res)).map;knownSaved=true;}catch{await store.delete(path);knownSaved=false;res=null;}}
 if(!res){const response=await window.parent.MushafiTajweed.fetchCorpus();if(!response.ok)throw Error('DOWNLOAD');const valid=await check(response);content=valid.map;if(store){try{await store.put(path,new Response(valid.bytes,{headers:{'content-type':'text/plain; charset=utf-8'}}));knownSaved=true;}catch{store=null;}}}
 $('status').textContent=knownSaved?'نصّ التجويد محفوظ على هذا الجهاز.':'النص متاح الآن، ولم يُحفظ على الجهاز.';page('reader');draw();
}catch{ $('status').textContent='تعذّر تنزيل النص أو التحقّق منه. أعد المحاولة.';}finally{loading=false;$('download').disabled=false;buttonState();}}
function codeUnits(node){const points=[0];let i=0;for(const c of node.data){i+=c.length;points.push(i);}return points;}
function draw(){const verses=content?.get(current);if(!verses)return;clearHighlights();const host=$('verses');host.replaceChildren();const name=SURAHS[current-1].name;$('surah-title').textContent='سورة '+name;$('reader-status').textContent='';const opening=$('opening');opening.textContent=start===0?ayahParts(content,current,1).heading:'';opening.hidden=!opening.textContent;
 const marks=Object.fromEntries(Object.keys(GROUP).map(g=>[g,[]]));let errors=0, pending=0;
 for(let j=start;j<Math.min(verses.length,start+limit);j++){
   const parts=ayahParts(content,current,j+1),text=parts.ayah,li=document.createElement('li'),label=document.createElement('span'),t=document.createElement('span');li.dataset.ref=`${current}:${j+1}`;label.className='number';label.textContent=ar(j+1);label.setAttribute('aria-label','الآية '+ar(j+1));t.className='ayah';const node=document.createTextNode(text);t.append(node);li.append(label,t);host.append(li);
   if(supports&&enabled&&current===42&&j+1===2){pending++;li.dataset.colorReview='pending';}
   else if(supports&&enabled){try{const offsets=codeUnits(node);const {clusters}=verseRules(text,current,j+1,parts.heading);for(const c of clusters){const range=new Range();range.setStart(node,offsets[c.start]);range.setEnd(node,offsets[c.end]);marks[c.kind].push(range);}}catch{errors++;}}
 }
 if(supports&&enabled)for(const [k,r] of Object.entries(marks))if(r.length)CSS.highlights.set('tj-'+k,new Highlight(...r));
 if(errors||!supports)$('reader-status').textContent=!supports?'تمييز الأحكام غير مدعوم في هذا المتصفح. يظهر النص من دون ألوان.':'ظهر بعض النص من دون تمييز لعدم التحقق من التلوين.';
 if(pending)$('reader-status').textContent='بعض المواضع معروضة بلا ألوان إلى أن تكتمل مراجعتها.';
 $('paging').hidden=verses.length<=limit;$('previous').disabled=start===0;$('next').disabled=start+limit>=verses.length;$('range').textContent=`${ar(start+1)}–${ar(Math.min(start+limit,verses.length))} من ${ar(verses.length)}`;
}
$('download').addEventListener('click',open);$('back').addEventListener('click',()=>page('home'));
$('colors').disabled=!supports;$('colors').addEventListener('click',()=>{enabled=!enabled;$('colors').textContent=enabled?'الألوان مفعّلة':'الألوان متوقفة';$('colors').setAttribute('aria-pressed',String(enabled));draw();});
el.addEventListener('change',()=>{current=Number(el.value);start=0;draw();});$('next').addEventListener('click',()=>{start+=limit;draw();});$('previous').addEventListener('click',()=>{start=Math.max(0,start-limit);draw();});
if(typeof caches!=='undefined')caches.open(cacheName).then(s=>s.match(path)).then(r=>{knownSaved=Boolean(r);buttonState();}).catch(()=>{});

const guideBody=$('guide-body');
for(const [i,[group,rules]] of GUIDE.entries()){
 const d=document.createElement('details');d.className='guide-group';d.open=i===0;
 const h=document.createElement('summary');h.textContent=group;d.append(h);
 const list=document.createElement('ul');
 for(const [title,description,color] of rules){
  const item=document.createElement('li');item.className='guide-item';const head=document.createElement('div');head.className='guide-item-head';
  const heading=document.createElement('h3');heading.textContent=title;const badge=document.createElement('span');badge.className='guide-badge '+(color||'unstyled');badge.textContent=color?COLOR_LABELS[color]:'بلا لون';head.append(heading,badge);
  const txt=document.createElement('p');txt.textContent=description;item.append(head,txt);list.append(item);
 }
 d.append(list);guideBody.append(d);
}
function openGuide(){guideFrom=screen;page('guide');}
function closeGuide(){page(guideFrom);if(guideFrom==='reader')draw();}
$('open-guide').addEventListener('click',openGuide);$('open-guide-home').addEventListener('click',openGuide);$('guide-back').addEventListener('click',closeGuide);

window.MushafiTajweedChild=Object.freeze({back(){if(screen==='guide'){closeGuide();return true;}if(screen==='reader'){page('home');return true;}return false;}});
let lastHeight=0;new ResizeObserver(()=>{let height=Math.ceil(document.body.getBoundingClientRect().height)+1;if(height===lastHeight||height<100)return;lastHeight=height;window.parent.postMessage({type:'mushafi-tajweed-height',height},location.origin);}).observe(document.body);
