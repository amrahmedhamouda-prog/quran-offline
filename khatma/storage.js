/* Keep the original single-plan snapshot untouched; new saves use the v2 slot. */
(function(){
'use strict';
const DB='mushafi-khatma-v1',STORE='plan',KEY='snapshot',MULTI='snapshots-v2';
let opening;
function db(){
 if(!opening){opening=new Promise((ok,no)=>{
  const req=indexedDB.open(DB,1);
  req.onupgradeneeded=()=>req.result.createObjectStore(STORE);
  req.onsuccess=()=>{const d=req.result;d.onversionchange=()=>{d.close();opening=null;};ok(d);};
  req.onerror=()=>no(req.error);req.onblocked=()=>no(Error('blocked'));
 });opening.catch(()=>{opening=null;});}return opening;
}
function latest(store,accept){
 const current=store.get(MULTI);
 current.onsuccess=()=>{if(current.result!==undefined){accept(current.result);return;}const old=store.get(KEY);old.onsuccess=()=>accept(old.result??null);};
}
async function read(){const d=await db();return new Promise((ok,no)=>{
 let result;const tx=d.transaction(STORE,'readonly');latest(tx.objectStore(STORE),raw=>{result=raw;});
 tx.oncomplete=()=>ok(result);tx.onabort=()=>no(tx.error);
});}
async function commit(expected,payload){const d=await db();return new Promise((ok,no)=>{
 let tx;try{tx=d.transaction(STORE,'readwrite',{durability:'strict'});}catch(e){if(!(e instanceof TypeError))throw e;tx=d.transaction(STORE,'readwrite');}
 let reason='fail';tx.onabort=()=>ok(reason);tx.oncomplete=()=>ok('ok');
 const s=tx.objectStore(STORE);
 latest(s,raw=>{try{
  if(raw!==expected){reason='stale';tx.abort();return;}
  // A stored null is intentional: do not resurrect the legacy plan after clearing.
  s.put(payload,MULTI);
  const replay=s.get(MULTI);replay.onsuccess=()=>{if(replay.result!==payload)tx.abort();};
 }catch{tx.abort();}});
});}
window.MushafiKhatmaStorage=Object.freeze({read,commit});
})();
