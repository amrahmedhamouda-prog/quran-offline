/* Reading-screen overlay. The recitation player and printed text are unchanged. */
(()=>{
 'use strict';
 const svgNS='http://www.w3.org/2000/svg', cds='https://cdn.mp3quran.net';
 const main=new Set(RECITERS.map(r=>r.id));
 const timingsCache=new Map();
 let extraIndex, session=null, frame=null, painted=[], request=0, webWaiting=false;
 const readExtra=()=>extraIndex??=fetch('ayah-times/catalogue-extra.json',{credentials:'same-origin'}).then(r=>r.ok?r.json():{}).catch(()=>({}));
 const tjDoc=()=>{if(cur.tab!=='tajweed')return null;const d=document.querySelector('#tj-app-frame')?.contentDocument;return d?.querySelector('#verses')?d:null;};
 let tjLast='';
 function tjPaint(doc,chapter,ayah){
  const key=ayah?`${chapter}:${ayah}`:'';
  if(!ayah){doc.querySelectorAll('li.tj-reciting').forEach(e=>e.classList.remove('tj-reciting'));tjLast='';return;}
  if(doc.querySelector('#reader').hidden)return;
  let li=doc.querySelector(`li[data-ref="${key}"]`);
  if(!li){
   const select=doc.querySelector('#surah');
   if(+select.value!==chapter){select.value=String(chapter);select.dispatchEvent(new Event('change'));}
   for(let i=0;i<40&&!(li=doc.querySelector(`li[data-ref="${key}"]`));i++){
    const first=+doc.querySelector('#verses li').dataset.ref.split(':')[1];
    const b=doc.querySelector(ayah<first?'#previous':'#next');if(b.disabled)break;b.click();
   }
   if(!li)return;
  }
  if(li.classList.contains('tj-reciting'))return;
  doc.querySelectorAll('li.tj-reciting').forEach(e=>e.classList.remove('tj-reciting'));li.classList.add('tj-reciting');
  if(tjLast!==key){tjLast=key;li.scrollIntoView({block:'center',behavior:'smooth'});}
 }
 function paintedClear(){
  const d=document.querySelector('#tj-app-frame')?.contentDocument;d?.querySelectorAll('li.tj-reciting').forEach(e=>e.classList.remove('tj-reciting'));
  for(const p of painted){p.verse.classList.remove('mshf-recited');p.shape?.remove();}
  painted=[];
 }
 function normalizedIntervals(starts,ends,count){
  if(!Array.isArray(starts)||!Array.isArray(ends)||starts.length!==count||ends.length!==count)return [];
  const result=[];let lastStart=-1,lastEnd=-1;
  for(let i=0;i<count;i++){
   const start=starts[i],span=ends[i];
   if(start==null||span==null)continue;
   if(!Number.isSafeInteger(start)||start<0||!Number.isSafeInteger(span)||span<=0||start<=lastStart||start<lastEnd||!Number.isSafeInteger(start+span))return [];
   lastStart=start;lastEnd=start+span;result.push([start,lastEnd,i+1]);
  }
  return result;
 }
 function ayahAt(intervals,pos){
  let lo=0,hi=intervals.length;
  while(lo<hi){const mid=(lo+hi)>>1;if(intervals[mid][0]<=pos)lo=mid+1;else hi=mid;}
  const row=intervals[lo-1];return row&&pos<row[1]?row[2]:0;
 }
 function loadTiming(rid){
  if(!timingsCache.has(rid))timingsCache.set(rid,Promise.all([mshfLoadTiming(rid),mshfLoadEnds(rid)]).catch(()=>{timingsCache.delete(rid);return null;}));
  return timingsCache.get(rid);
 }
 function localDigest(blob,signal){return new Promise(resolve=>{
  if(signal.aborted||!(blob instanceof Blob))return resolve(null);
  let worker;
  try{worker=new Worker('ayah-hash-worker.js');}catch(_){return resolve(null);}
  const timeout=setTimeout(()=>done(null),45000);
  const abort=()=>done(null);
  function done(value){clearTimeout(timeout);worker.terminate();signal.removeEventListener('abort',abort);resolve(value);}
  signal.addEventListener('abort',abort,{once:true});
  worker.onerror=abort;worker.onmessage=({data})=>done(data);
  try{worker.postMessage(blob);}catch(_){done(null);}
 });}
 function exactLocalBlob(track){return track.verseSource instanceof Blob?track.verseSource:null;}
 function clearSession(){session?.abort.abort();session=null;paintedClear();}
 async function loadFor(candidate){
  const {track,abort}=candidate,{rid,s,local}=track,signal=abort.signal;
  if(!hasRecording(rid,s))return null;
  const source=audioURL(rid,s);
  let canon=source;
  if(!main.has(rid)){
   const ed=(await readExtra())[rid];
   if(signal.aborted||!/^mp3pop_\d+$/.test(rid)||typeof ed!=='string'||!/^[-a-z0-9]+\/r[1-9]\d*$/.test(ed))return null;
   canon=`${cds}/audio/${ed}/${String(s).padStart(3,'0')}.mp3`;
  }
  if(!canon.startsWith(`${cds}/audio/`))return null;
  const pair=await loadTiming(rid);if(signal.aborted||!pair)return null;
  const row=pair[0]?.[s],ends=pair[1]?.[s];
  if(!row||!Number.isSafeInteger(row[0])||row[0]<=0||typeof row[1]!=='string'||!(/^[0-9a-f]{64}$/).test(row[1]))return null;
  const intervals=normalizedIntervals(row[2],ends,DATA.verses[s-1]?.length);
  if(!intervals.length)return null;
  if(local){
   // Verify the exact Blob explicitly passed into playback, never a later file with the same name.
   // A restored/auto-queued native local track may not expose that Blob. Leave it unhighlighted.
   const blob=exactLocalBlob(track);
   if(!blob||blob.size!==row[0]||await localDigest(blob,signal)!==row[1]||signal.aborted)return null;
  }else{
   // Timing release is bound to the provider's exact original CDN edition/surah.
   // HEAD checks the live canonical URL and published file size without re-downloading the audio.
   const timeout=setTimeout(()=>abort.abort(),8000);
   try{
    const response=await fetch(source,{method:'HEAD',credentials:'omit',cache:'no-store',signal});
    if(response.status!==200||response.url!==canon||response.headers.get('Content-Length')!==String(row[0]))return null;
   }finally{clearTimeout(timeout);}
  }
  return intervals;
 }
 function roundedPath(raw){
  const parts=raw.trim().split(/(?=M)/);
  const paths=parts.map(part=>{
   if(!/^M\s*-?[\d.]+[\s,]+-?[\d.]+(?:\s*L\s*-?[\d.]+[\s,]+-?[\d.]+){2,}\s*Z$/.test(part.trim()))return '';
   const vertices=[...part.matchAll(/([ML])\s*(-?[\d.]+)[\s,]+(-?[\d.]+)/g)].map(m=>[+m[2],+m[3]]);
   if(vertices.some(p=>!p.every(Number.isFinite)))return '';
   if(vertices.length>3&&vertices[0][0]===vertices.at(-1)[0]&&vertices[0][1]===vertices.at(-1)[1])vertices.pop();
   const n=vertices.length, along=(a,b)=>{
    const dist=Math.hypot(a[0]-b[0],a[1]-b[1]),t=dist?Math.min(8.5/dist,.43):0;
    return [0,1].map(i=>(a[i]+(b[i]-a[i])*t).toFixed(3)).join(' ');
   };
   return vertices.map((p,i)=>`${i?'L':'M'} ${along(p,vertices[(i+n-1)%n])} Q ${p.join(' ')} ${along(p,vertices[(i+1)%n])}`).join(' ')+' Z';
  });
  return paths.every(Boolean)?paths.join(' '):'';
 }
 function paint(chapter,ayah){
  if(!ayah){paintedClear();return;}
  const key=`${chapter}:${ayah}`;
  if(painted.length&&painted.every(p=>p.verse.isConnected&&p.verse.dataset.ayahHit===key))return;
  paintedClear();
  for(const verse of frame.querySelectorAll(`[data-ayah-hit="${key}"]`)){
   if(verse.localName==='path'){
    const d=roundedPath(verse.getAttribute('d')||'');if(!d)continue;
    const shape=document.createElementNS(svgNS,'path');
    shape.setAttribute('d',d);shape.setAttribute('class','mshf-recited-shape');shape.setAttribute('aria-hidden','true');shape.setAttribute('data-recited-verse',key);
    verse.parentElement.prepend(shape);painted.push({verse,shape});
   }else if(verse.classList.contains('madina-reflow-ayah')){
    verse.classList.add('mshf-recited');painted.push({verse});
   }
  }
 }
 function draw(){
  request=0;
  const track=playing;
  const tj=tjDoc();
  if(document.hidden||(!tj&&(!frame||!frame.isConnected||cur.tab!=='mushaf'||cur.mushafMem))||!track||track.clip||audio.ended||audio.error){clearSession();return;}
  if(session?.track!==track){
   clearSession();
   if(audio.paused||audio.status==='loading'||webWaiting)return;
   const candidate={track,abort:new AbortController(),intervals:null};session=candidate;
   loadFor(candidate).then(v=>{if(session===candidate){session.intervals=v;schedule();}}).catch(()=>{});
  }
  const pos=audio.currentTime;
  if(audio.paused||audio.seeking||audio.status==='loading'||webWaiting||!Number.isFinite(pos)||!session?.intervals){paintedClear();return;}
  if(tj)tjPaint(tj,track.s,ayahAt(session.intervals,pos*1000));else paint(track.s,ayahAt(session.intervals,pos*1000));
 }
 function schedule(){if(!request)request=requestAnimationFrame(draw);}
 for(const n of ['playing','timeupdate','pause','ended','emptied','error','seeking','seeked','loadedmetadata'])audio.addEventListener(n,schedule);
 if(!nativeRecitation){
  audio.addEventListener('waiting',()=>{webWaiting=true;schedule();});
  for(const n of ['playing','emptied','loadedmetadata'])audio.addEventListener(n,()=>{webWaiting=false;schedule();});
 }
 document.addEventListener('visibilitychange',()=>{if(document.hidden){cancelAnimationFrame(request);request=0;clearSession();}else schedule();});
 window.addEventListener('online',()=>{if(session&&!session.intervals){clearSession();schedule();}});
 const redraws=new MutationObserver(schedule);
 function syncFrame(){
  const next=document.querySelector('#madina-reading-frame');
  if(frame===next)return;
  redraws.disconnect();paintedClear();frame=next;
  if(frame)redraws.observe(frame,{childList:true,subtree:true});
  schedule();
 }
 new MutationObserver(syncFrame).observe(document.querySelector('#view'),{childList:true});syncFrame();
})();
