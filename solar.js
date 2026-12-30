(function(g){'use strict';
 const METHODS={UmmAlQura:['أم القرى','Umm al-Qura'],Egyptian:['الهيئة المصرية العامة للمساحة','Egyptian General Authority of Survey'],MuslimWorldLeague:['رابطة العالم الإسلامي','Muslim World League'],Karachi:['جامعة العلوم الإسلامية، كراتشي','Karachi'],NorthAmerica:['أمريكا الشمالية (إسنا)','North America (ISNA)'],Dubai:['دبي','Dubai'],Kuwait:['الكويت','Kuwait'],Qatar:['قطر','Qatar'],Singapore:['سنغافورة','Singapore'],Turkey:['تركيا','Turkey']};
 function validZone(value){try{if(typeof value!=='string'||value.length>70)return false;new Intl.DateTimeFormat('en',{timeZone:value});return true;}catch(_){return false;}}
 function coordinate(v,lo,hi){return typeof v==='number'&&Number.isFinite(v)&&v>=lo&&v<=hi;}
 function location(o){return !!o&&coordinate(o.lat,-90,90)&&coordinate(o.lon,-180,180)&&validZone(o.zone);}
 function civil(time,zone){const o={};for(const p of new Intl.DateTimeFormat('en-CA',{timeZone:zone,calendar:'gregory',numberingSystem:'latn',year:'numeric',month:'numeric',day:'numeric'}).formatToParts(time))if(p.type!=='literal')o[p.type]=+p.value;return new Date(o.year,o.month-1,o.day,12,0,0,0);}
 const finite=d=>d instanceof Date&&isFinite(d.getTime());
 const plus=(d,m)=>finite(d)?new Date(d.getTime()+m*60000):null;
 function calc(lib,profile,time=new Date()){
  if(!location(profile)||!finite(time))return null;
  const method=Object.hasOwn(METHODS,profile.method)?profile.method:'UmmAlQura';const p=lib.CalculationMethod[method]();
  if(method==='UmmAlQura'&&profile.ramadan)p.adjustments.isha=30;
  p.madhab=profile.hanafi?lib.Madhab.Hanafi:lib.Madhab.Shafi;
  const xy=new lib.Coordinates(profile.lat,profile.lon);
  const d=civil(time,profile.zone),d2=new Date(d);d2.setDate(d2.getDate()+1);
  // Library v4.4.6 selects a solar cycle by longitude and a Gregorian date.
  // Near the date line, choose the cycle whose noon is on the selected civil
  // date in the actual IANA zone (not the device zone).
  function forCivilDay(wanted){
   for(const delta of [0,-1,1]){
    const trial=new Date(wanted);trial.setDate(trial.getDate()+delta);
    const times=new lib.PrayerTimes(xy,trial,p);
    if(finite(times.dhuhr)&&+civil(times.dhuhr,profile.zone)===+wanted)return times;
   }
   return {};
  }
  const day=forCivilDay(d),tomorrow=forCivilDay(d2);
  const night=finite(day.maghrib)&&finite(tomorrow.fajr)&&tomorrow.fajr-day.maghrib>0&&tomorrow.fajr-day.maghrib<86400000?(tomorrow.fajr-day.maghrib)/60000:null;
  const scheduled=key=>finite(day[key])?day[key]:null;
  const duha=finite(day.sunrise)&&finite(day.dhuhr)&&day.dhuhr-day.sunrise>1200000?plus(day.sunrise,20):null;
  const items=Object.fromEntries(['fajr','sunrise','dhuhr','asr','maghrib','isha'].map(k=>[k,scheduled(k)]));
  Object.assign(items,{duha,firstThird:night!==null?plus(day.maghrib,night/3):null,midnight:night!==null?plus(day.maghrib,night/2):null});
  const next=['fajr','dhuhr','asr','maghrib','isha'].map(k=>[k,items[k]]).find(([,v])=>v&&v>time)||(finite(tomorrow.fajr)&&tomorrow.fajr>time?['fajr',tomorrow.fajr]:null);
  return {items,next,day:d,method,qibla:(Math.abs(profile.lat)===90?null:lib.Qibla(xy))};
 }
 g.MushafiSolar={METHODS,validZone,location,civil,calc};
})(globalThis);
