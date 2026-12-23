'use strict';
importScripts('sha256.min.js');
self.onmessage=async ({data:blob})=>{
 try{
  if(!(blob instanceof Blob))throw Error('no audio');
  const digest=sha256.create(),size=262144;
  for(let i=0;i<blob.size;i+=size)digest.update(await blob.slice(i,i+size).arrayBuffer());
  self.postMessage(digest.hex());
 }catch(_){self.postMessage(null);}
};
