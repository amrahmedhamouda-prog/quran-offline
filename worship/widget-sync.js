(function(g){'use strict';
 const PRAYERS=['fajr','sunrise','dhuhr','asr','maghrib','isha'];
 const DAY=86400000;
 const key=d=>`${d.getFullYear()}-${String(d.getMonth()+1).padStart(2,'0')}-${String(d.getDate()).padStart(2,'0')}`;
 const utcKey=t=>new Date(t).toISOString().slice(0,10);
 const finder=profile=>{
  const f=new Intl.DateTimeFormat('en-CA',{timeZone:profile.zone,calendar:'gregory',numberingSystem:'latn',year:'numeric',month:'2-digit',day:'2-digit'});
  return t=>{const a=Object.fromEntries(f.formatToParts(t).map(p=>[p.type,p.value]));return `${a.year}-${a.month}-${a.day}`;};
 };
 function worker(lib,profile,now){
  const local=finder(profile),generated=local(now),anchor=Date.parse(generated+'T12:00:00Z');
  function row(i){
   const utc=anchor+i*DAY,d=utcKey(utc),t=[utc,utc-43200000,utc+43200000].find(x=>local(x)===d);
   if(t===undefined)return null; // A local civil day can be skipped entirely when a zone changes its legal date.
   const r=MushafiSolar.calc(lib,profile,new Date(t));if(!r||key(r.day)!==d)return null;
   return [d,PRAYERS.map(k=>r.items[k]?.getTime()||0)];
  }
  return {generated,row};
 }
 // Widget-only label: the saved coordinates, zone and calculation profile stay unchanged.
 const generic=name=>!name||/^(?:موقع الجهاز|Device location)$/i.test(String(name).trim());
 function displayName(p,list,english){
  const fallback=String(p.name||'').trim();
  if(!generic(fallback)||!Array.isArray(list)||!Number.isFinite(p.lat)||!Number.isFinite(p.lon))return fallback;
  const r=Math.PI/180, hits=new Map();
  for(const c of list){
   if(c[4]!==p.zone||!Number.isFinite(c[2])||!Number.isFinite(c[3]))continue;
   const name=(english?c[0]:c[1]||c[0])?.trim();if(!name)continue;
   const y=(c[2]-p.lat)*r,x=(c[3]-p.lon)*r;
   const q=Math.sin(y/2)**2+Math.cos(p.lat*r)*Math.cos(c[2]*r)*Math.sin(x/2)**2;
   const d=12742*Math.asin(Math.sqrt(Math.min(1,q)));
   if(d<=(hits.get(name)??15))hits.set(name,d);
  }
  const ordered=[...hits].sort((a,b)=>a[1]-b[1]);
  return ordered[0]&&ordered[0][1]<=12&&(!ordered[1]||ordered[1][1]-ordered[0][1]>=3)?ordered[0][0]:fallback;
 }
 g.MushafiWidgetSync=Object.freeze({worker,generic,displayName});
})(globalThis);
