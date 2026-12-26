const here=new URL('./',import.meta.url), renderer=new URL('renderer/',here), cacheName='mushafi-kfg-publisher-pages-v1', keyPrefix='qz:kfg-pdf-v1:';
const words=(a,e)=>document.documentElement.lang==='en'?e:a;
const b64=array=>btoa(String.fromCharCode(...new Uint8Array(array)));
const sha=async bytes=>b64(await crypto.subtle.digest('SHA-256',bytes));
const stores={get(k,d){try{return JSON.parse(localStorage.getItem(keyPrefix+k))??d;}catch{return d;}},set(k,v){try{localStorage.setItem(keyPrefix+k,JSON.stringify(v));}catch{}}};
const sourceUrl=(u)=>{const a=new URL(u);if(a.protocol!=='https:'||a.hostname!=='cdn.quran.ws'||!a.pathname.startsWith('/KFGQPC/resources/quran-translations/')||!a.pathname.endsWith('.pdf'))throw Error('Unexpected publisher URL');return a;};
let api=null,active=null;
const getPDFJS=()=>api||(api=import(new URL('legacy/build/pdf.mjs',renderer)).then(p=>{p.GlobalWorkerOptions.workerSrc=new URL('legacy/build/pdf.worker.mjs',renderer).href;return p;}));
const indexReq=async spec=>{const res=await fetch(new URL(`page-indices/${spec.runtimeIndex}`,here));if(!res.ok)throw Error('Index unavailable');const bytes=await res.arrayBuffer();const hex=Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',bytes)),x=>x.toString(16).padStart(2,'0')).join('');if(hex!==spec.runtimeIndexHash)throw Error('Index integrity');const r=JSON.parse(new TextDecoder('utf-8',{fatal:true}).decode(bytes));if(r.slug!==spec.slug||r.bytes!==spec.bytes||r.pageCount!==spec.pageCount||r.chunkSize!==524288||r.chunkSha256B64.length!==Math.ceil(r.bytes/r.chunkSize)||!r.chunkSha256B64.every(x=>/^[A-Za-z0-9+/]{43}=$/.test(x)))throw Error('Malformed index');sourceUrl(r.source);return r;};
function chunkKey(r,i){return new URL(`saved-edition-data/${r.sha256}/${i}`,here).href;}
const purgeVolume=async(r,c)=>{const entries=await c?.keys()||[];await Promise.all(entries.filter(entry=>entry.url.startsWith(new URL(`saved-edition-data/${r.sha256}/`,here).href)).map(req=>c.delete(req)));};
async function cacheOrNull(){try{return globalThis.caches?await caches.open(cacheName):null;}catch{return null;}}
async function verify(r,i,b){return b.byteLength===Math.min(r.chunkSize,r.bytes-i*r.chunkSize)&&await sha(b)===r.chunkSha256B64[i];}
async function loadChunk(r,i,q,save){const c=await cacheOrNull(), k=chunkKey(r,i);const saved=await c?.match(k);if(saved){const sb=await saved.arrayBuffer();if(await verify(r,i,sb))return sb;await c.delete(k);}
 const start=i*r.chunkSize,end=Math.min(r.bytes,start+r.chunkSize)-1;
 let data=null,lastStatus=null;for(const extra of [0,1]){
  const first=extra&&start>0?start-1:start,last=extra&&start===0?Math.min(r.bytes-1,end+1):end;
  const res=await fetch(sourceUrl(r.source),{headers:{Range:`bytes=${first}-${last}`},credentials:'omit',redirect:'error',cache:extra?'reload':'no-store',signal:q});lastStatus=res.status;
  if(res.status!==206){await res.body?.cancel();if(res.status!==200)break;continue;}
  const bytes=await res.arrayBuffer();if(bytes.byteLength!==last-first+1)continue;const trimmed=bytes.slice(start-first,end-first+1);if(await verify(r,i,trimmed)){data=trimmed;break;}
 }if(!data)throw Error(`Publisher page range did not verify (HTTP ${lastStatus}, ${start}-${end})`);
 if(save){if(!c)throw Error('Offline storage is not available');await c.put(k,new Response(data.slice(0),{headers:{'Content-Type':'application/octet-stream'}}));}
 return data;
}
function pipeline(r,p,onError){const aborter=new AbortController();const n=new Map();let waiting=[],running=0,stopped=false;
 function flush(){while(waiting.length&&running<5){running++;const k=waiting.shift();loadChunk(r,k.i,aborter.signal,false).then(k.resolve,k.reject).finally(()=>{running--;flush();});}}
 function chunk(i){if(!n.has(i)){const pr=new Promise((resolve,reject)=>{waiting.push({i,resolve,reject});flush();});n.set(i,pr);pr.then(()=>{if(n.size>28)n.delete(n.keys().next().value);},()=>n.delete(i));}return n.get(i);}
 class VerifiedRange extends p.PDFDataRangeTransport{
   constructor(){super(r.bytes,null,false);}
   requestDataRange(start,end){if(stopped)return;void (async()=>{const blocks=[];for(let i=Math.floor(start/r.chunkSize);i<=Math.floor((end-1)/r.chunkSize);i++)blocks.push(chunk(i));const data=await Promise.all(blocks);if(stopped)return;const result=new Uint8Array(end-start);let pos=0;for(let j=0;j<data.length;j++){const lo=j===0?start%r.chunkSize:0,n=Math.min(data[j].byteLength-lo,result.length-pos);result.set(new Uint8Array(data[j],lo,n),pos);pos+=n;}if(pos!==result.length)throw Error('Incomplete PDF range');this.onDataRange(start,result);})().catch(error=>{if(!stopped)onError(error);});}
   abort(){if(stopped)return;stopped=true;aborter.abort();for(const k of waiting)k.reject(new Error('Page request ended'));waiting=[];n.clear();}
 }
 return new VerifiedRange();
}
function close(){if(!active)return;const t=active;active=null;t.renderTask?.cancel();t.offlineJob?.abort();t.loading?.destroy().catch(()=>{});t.range?.abort();}
function button(text,cb){const b=document.createElement('button');b.type='button';b.textContent=text;b.onclick=cb;return b;}
export function unmount(){close();}
export async function mount(root,edition){close();const t={};active=t;const specs=edition.pageVolumes;if(!specs?.length)return;const saved=stores.get(edition.id,{});let volume=Number.isInteger(saved.volume)&&specs[saved.volume]?saved.volume:0, page=saved.page||1, zoom=1, serial=0;const controls=document.createElement('div'), canvas=document.createElement('canvas'), viewport=document.createElement('div'), notice=document.createElement('p');
 controls.className='mshf-publisher-controls';canvas.className='mshf-publisher-canvas';viewport.className='mshf-publisher-viewport';viewport.append(canvas);notice.className='mshf-publisher-status';notice.role='status';canvas.setAttribute('role','img');canvas.hidden=true;
 const index=document.createElement('input');index.type='number';index.min='1';index.inputMode='numeric';index.setAttribute('aria-label',words('رقم الصفحة','Page number'));
 const count=document.createElement('span'), prev=button(words('السابق','Previous'),()=>goto(page-1)),next=button(words('التالي','Next'),()=>goto(page+1));
 const prevVolume=button(words('المجلد السابق','Previous volume'),()=>change(volume-1)),nextVolume=button(words('المجلد التالي','Next volume'),()=>change(volume+1));
 const go=button(words('اذهب إلى الصفحة','Go to page'),()=>goto(Number(index.value)));index.onkeydown=e=>{if(e.key==='Enter')goto(Number(index.value));};
 const zoomOut=button('−',()=>scale(zoom/1.25)),zoomIn=button('+',()=>scale(zoom*1.25));zoomOut.setAttribute('aria-label',words('تصغير','Zoom out'));zoomIn.setAttribute('aria-label',words('تكبير','Zoom in'));
 const offline=button(words('حفظ المجلد دون اتصال','Save volume for offline reading'),()=>void save());const clear=button(words('حذف تنزيل المجلد','Remove saved volume'),()=>void erase());clear.hidden=true;
 controls.append(prevVolume,nextVolume,prev,index,count,go,next,zoomOut,zoomIn,offline,clear);root.append(controls,notice,viewport);
 const err=error=>{if(active!==t)return;if(t.removed)return;notice.textContent=words('تعذّر فتح هذه الصفحة. تحقّق من الاتصال ثم أعد المحاولة.','Could not open this page. Check your connection and try again.');if(!controls.querySelector('[data-pdf-retry]')){const r=button(words('إعادة المحاولة','Retry'),()=>{r.remove();void load(volume,page);});r.dataset.pdfRetry='true';controls.append(r);}console.warn('Publisher page could not be read:',error.message);};
 function update(){const s=specs[volume];prevVolume.hidden=nextVolume.hidden=specs.length<2;prevVolume.disabled=volume===0;nextVolume.disabled=volume===specs.length-1;prev.disabled=page<=1;next.disabled=page>=s.pageCount;count.textContent=`/ ${s.pageCount}${specs.length>1?` · ${words('المجلد','Volume')} ${volume+1}/${specs.length}`:''}`;index.value=String(page);index.max=String(s.pageCount);clear.hidden=!stores.get(`saved:${s.slug}`,false);offline.hidden=clear.hidden===false;}
 function scale(value){zoom=Math.max(1,Math.min(3,value));if(t.doc)void render();}
 function goto(num){if(!Number.isInteger(num))return;page=Math.min(specs[volume].pageCount,Math.max(1,num));stores.set(edition.id,{volume,page});update();if(t.doc)void render();}
 function change(num){if(!specs[num])return;t.offlineJob?.abort();void load(num,1);}
 async function load(v,pg){const step=++serial;volume=v;page=Math.min(specs[v].pageCount,Math.max(1,Number.isInteger(pg)?pg:1));zoom=1;t.doc=null;t.renderTask?.cancel();t.range?.abort();void t.loading?.destroy().catch(()=>{});update();canvas.hidden=true;offline.disabled=true;notice.textContent=words('جارٍ فتح الصفحة…','Opening page…');try{const [p,r]=await Promise.all([getPDFJS(),indexReq(specs[v])]);if(active!==t||step!==serial)return;t.index=r;const range=pipeline(r,p,e=>{range.abort();void t.loading?.destroy().catch(()=>{});err(e);});t.range=range;
  t.loading=p.getDocument({range,disableStream:true,disableAutoFetch:true,rangeChunkSize:r.chunkSize,isEvalSupported:false,enableXfa:false,cMapUrl:new URL('cmaps/',renderer).href,cMapPacked:true,standardFontDataUrl:new URL('standard_fonts/',renderer).href,wasmUrl:new URL('wasm/',renderer).href,stopAtErrors:true,maxImageSize:20000000});
  const doc=await t.loading.promise;if(active!==t||step!==serial)return;if(doc.numPages!==r.pageCount)throw Error('Publisher page count mismatch');t.doc=doc;offline.disabled=false;stores.set(edition.id,{volume,page});await render();
 }catch(e){if(active===t&&step===serial)err(e);}}
 async function render(){const step=serial,thePage=page;if(!t.doc)return;t.renderTask?.cancel();notice.textContent=words('جارٍ فتح الصفحة…','Opening page…');try{const pg=await t.doc.getPage(thePage);if(active!==t||step!==serial||thePage!==page)return;const ideal=pg.getViewport({scale:1}), cssWidth=Math.min(850,root.clientWidth||400)*zoom, v=pg.getViewport({scale:Math.min(cssWidth*Math.min(2,devicePixelRatio||1),2100)/ideal.width});const fresh=document.createElement('canvas');fresh.width=Math.ceil(v.width);fresh.height=Math.ceil(v.height);t.renderTask=pg.render({canvas:fresh,viewport:v});await t.renderTask.promise;if(active!==t||step!==serial||thePage!==page)return;
  canvas.width=fresh.width;canvas.height=fresh.height;canvas.style.width=`${cssWidth}px`;canvas.getContext('2d',{alpha:false}).drawImage(fresh,0,0);canvas.hidden=false;canvas.setAttribute('aria-label',words(`صورة الصفحة ${thePage}`,`Page image ${thePage}`));canvas.dataset.page=String(thePage);notice.textContent='';
 }catch(e){if(e.name!=='RenderingCancelledException'&&active===t&&step===serial)err(e);}}
 async function save(){if(t.offlineJob){t.offlineJob.abort();return;}if(!t.index)return;const r=t.index;const job=new AbortController();t.offlineJob=job;let done=0;try{const c=await cacheOrNull();if(!c)throw Error('Storage unavailable');await navigator.storage?.persist?.();const est=await navigator.storage?.estimate?.();if(est?.quota&&est.quota-est.usage<r.bytes+16000000)throw new DOMException('Not enough browser storage for this volume','QuotaExceededError');offline.textContent=words('إلغاء الحفظ','Cancel saving');
  for(let i=0;i<r.chunkSha256B64.length;i+=3){const batch=await Promise.allSettled(r.chunkSha256B64.slice(i,i+3).map((_,j)=>loadChunk(r,i+j,job.signal,true)));const failed=batch.find(x=>x.status==='rejected');if(failed)throw failed.reason;done=Math.min(r.bytes,(i+3)*r.chunkSize);if(t.offlineJob===job)notice.textContent=`${Math.floor(done/1000000)} / ${Math.ceil(r.bytes/1000000)} MB`;}
  stores.set(`saved:${r.slug}`,true);notice.textContent=words('تم حفظ المجلد للقراءة دون اتصال.','Volume saved for offline reading.');
 }catch(e){job.abort();await purgeVolume(r,await cacheOrNull()).catch(()=>{});if(e.name!=='AbortError')console.warn('Publisher offline save failed:',e.name,e.message);if(active===t&&t.index===r)notice.textContent=e.name==='AbortError'?words('أُلغي الحفظ.','Saving cancelled.'):e.name==='QuotaExceededError'?words('لا توجد مساحة كافية لحفظ هذا المجلد على الجهاز. لم يُحفظ الملف.','There is not enough device storage for this volume. No file was saved.'):words('لم يكتمل الحفظ. تحقّق من الاتصال والمساحة المتاحة.','Saving did not finish. Check connection and available storage.');}finally{if(t.offlineJob===job){t.offlineJob=null;offline.textContent=words('حفظ المجلد دون اتصال','Save volume for offline reading');update();}}}
 async function erase(){const r=t.index;if(!r)return;const c=await cacheOrNull();await purgeVolume(r,c);stores.set(`saved:${r.slug}`,false);update();notice.textContent=words('حُذف تنزيل المجلد.','Saved volume removed.');}
 let touch=null;viewport.onpointerdown=e=>{if(e.pointerType!=='mouse'&&zoom===1)touch=[e.clientX,e.clientY];};viewport.onpointercancel=()=>{touch=null;};viewport.onpointerup=e=>{if(!touch)return;const dx=e.clientX-touch[0],dy=e.clientY-touch[1];touch=null;if(Math.abs(dx)>55&&Math.abs(dx)>Math.abs(dy)*1.4)goto(page+(dx>0?1:-1));};
 void load(volume,page);
}
