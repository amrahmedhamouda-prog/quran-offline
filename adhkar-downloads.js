/* Downloading is user-initiated, separate from reading the dhikr or playing saved audio. */
(() => {
 const count=129, retired=new Set(['od-176']),name='mushafi-adhkar-downloads-v1',storeName='audio';
 let db, manifest, keys=new Set(), active=null, failure=null, checked=false;
 const open=()=>db||(db=new Promise((ok,no)=>{const r=indexedDB.open(name,1);r.onupgradeneeded=()=>r.result.createObjectStore(storeName);r.onsuccess=()=>ok(r.result);r.onerror=()=>{db=null;no(r.error);};}));
 async function tx(mode,fn){const h=await open();return new Promise((ok,no)=>{const t=h.transaction(storeName,mode),r=fn(t.objectStore(storeName));t.oncomplete=()=>ok(r.result);t.onerror=t.onabort=()=>no(t.error||Error('Storage error'));});}
 async function metadata(){
  if(!manifest)manifest=fetch('adhkar-download-manifest.json',{cache:'no-cache',credentials:'same-origin',redirect:'error'}).then(async r=>{
   if(!r.ok)throw Error('Manifest unavailable');const m=await r.json();
   if(Object.keys(m).length!==count||!Object.entries(m).every(([k,v])=>/^[a-z][a-z0-9-]{1,48}$/.test(k)&&/^https:\/\/audio\.opendua\.org\/hisn\/v0\.0\.3\/OD-[0-9-]+\.mp3$/.test(v?.url)&&typeof v.sha256==='string'&&/^[a-f0-9]{64}$/.test(v.sha256)&&Number.isSafeInteger(v.length)&&v.length>0&&v.length<=2_000_000))throw Error('Invalid audio manifest');
   return m;
  }).catch(e=>{manifest=null;throw e;});return manifest;
 }
 function snapshot(){return {expected:count,saved:keys.size,checked,busy:!!active,key:active?.id||'',done:active?.done||0,total:active?.total||0,failure};}
 function changed(){dispatchEvent(new Event('mushafi-adhkar-cache'));}
 async function refresh(){keys=new Set((await tx('readonly',s=>s.getAllKeys())).filter(k=>!retired.has(k)));checked=true;changed();}
 const ready=()=>refresh().catch(()=>{checked=true;changed();});
 async function read(k){if(typeof k!=='string'||retired.has(k)||!keys.has(k)&&checked)return null;const row=await tx('readonly',s=>s.get(k));if(!(row instanceof Blob)||row.type!=='audio/mpeg'||!row.size)return null;return row;}
 async function saveTrack(k,v,signal){
  const r=await fetch(v.url,{cache:'no-store',credentials:'omit',redirect:'error',signal});
  if(!r.ok||!/^audio\/mpeg(?:\s*;|$)/i.test(r.headers.get('content-type')||'')||!r.body)throw Error('Audio unavailable');
  const reader=r.body.getReader(),bytes=new Uint8Array(v.length);let o=0;
  try{while(true){const {done,value}=await reader.read();if(done)break;if(o+value.length>v.length)throw Error('Unexpected audio length');bytes.set(value,o);o+=value.length;}}finally{await reader.cancel().catch(()=>{});}
  if(o!==v.length)throw Error('Incomplete audio');
  const actual=Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',bytes)),x=>x.toString(16).padStart(2,'0')).join('');
  if(actual!==v.sha256)throw Error('Audio integrity check failed');
  if(signal.aborted)throw signal.reason;
  await tx('readwrite',s=>s.put(new Blob([bytes],{type:'audio/mpeg'}),k));keys.add(k);
 }
 async function download(id='all'){
  if(active||retired.has(id))return;if(!navigator.onLine){failure='offline';changed();return;}
  const job={id,controller:new AbortController(),done:0,total:0};active=job;failure=null;changed();
  try{
   const m=await metadata();if(!checked)await refresh();const ids=(id==='all'?Object.keys(m):Object.hasOwn(m,id)?[id]:[]).filter(k=>!keys.has(k));job.total=ids.length;changed();
   for(const k of ids){const signal=AbortSignal.any([job.controller.signal,AbortSignal.timeout(25000)]);if(signal.aborted)throw signal.reason;await saveTrack(k,m[k],signal);job.done++;changed();}
  }catch(e){failure=job.controller.signal.aborted?'cancelled':e?.name==='QuotaExceededError'?'space':'failed';}
  finally{if(active===job)active=null;changed();}
 }
 const cancel=()=>active?.controller.abort();
 window.MushafiAdhkarDownloads=Object.freeze({snapshot,has:k=>keys.has(k),ready,read,download,cancel});
})();
