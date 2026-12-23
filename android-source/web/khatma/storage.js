/* Compare, write, verify and commit the complete snapshot under a single IDB write lock. */
(function(){
'use strict';
const DB='mushafi-khatma-v1',STORE='plan',KEY='snapshot';
let opening;
function db(){
 if(!opening){opening=new Promise((ok,no)=>{
  const req=indexedDB.open(DB,1);
  req.onupgradeneeded=()=>req.result.createObjectStore(STORE);
  req.onsuccess=()=>{const d=req.result;d.onversionchange=()=>{d.close();opening=null;};ok(d);};
  req.onerror=()=>no(req.error);req.onblocked=()=>no(Error('blocked'));
 });opening.catch(()=>{opening=null;});}
 return opening;
}
async function read(){const d=await db();return new Promise((ok,no)=>{
 let res;const tx=d.transaction(STORE,'readonly');const req=tx.objectStore(STORE).get(KEY);
 req.onsuccess=()=>{res=req.result??null;};tx.oncomplete=()=>ok(res);tx.onabort=()=>no(tx.error);
});}
async function commit(expected,payload){const d=await db();return new Promise((ok,no)=>{
 let tx;try{tx=d.transaction(STORE,'readwrite',{durability:'strict'});}catch(e){if(!(e instanceof TypeError))throw e;tx=d.transaction(STORE,'readwrite');}
 let reason='fail';tx.onabort=()=>ok(reason);tx.oncomplete=()=>ok('ok');
 const s=tx.objectStore(STORE), before=s.get(KEY);
 before.onsuccess=()=>{
  try{
   if((before.result??null)!==expected){reason='stale';tx.abort();return;}
   if(payload===null)s.delete(KEY);else s.put(payload,KEY);
   const replay=s.get(KEY);replay.onsuccess=()=>{if((replay.result??null)!==payload)tx.abort();};
  }catch{tx.abort();}
 };
});}
window.MushafiKhatmaStorage=Object.freeze({read,commit});
})();
