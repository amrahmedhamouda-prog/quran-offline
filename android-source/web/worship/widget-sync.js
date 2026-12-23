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
 g.MushafiWidgetSync=Object.freeze({worker});
})(globalThis);
