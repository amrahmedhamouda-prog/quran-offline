/* Mushafi Khatma: canonical zero-based verse ordinals inside the versioned Hafs data. */
(function(global){
'use strict';
const DAY=86400000, KEY='qz:khatma-plan-hafs-v1', EDITION='hafs-madinah-604-tanzil-v1';
const fmt=new Map();
function formatter(zone){
 if(typeof zone!=='string'||zone.length>80||!zone)throw Error('zone');
 if(!fmt.has(zone))fmt.set(zone,new Intl.DateTimeFormat('en-CA',{timeZone:zone,calendar:'gregory',numberingSystem:'latn',year:'numeric',month:'2-digit',day:'2-digit'}));
 return fmt.get(zone);
}
function day(iso){
 if(typeof iso!=='string'||!/^[1-9]\d{3}-\d\d-\d\d$/.test(iso))return null;
 const ms=Date.parse(iso+'T00:00:00Z');
 return Number.isFinite(ms)&&new Date(ms).toISOString().slice(0,10)===iso?ms/DAY:null;
}
function isoDay(d){return new Date(d*DAY).toISOString().slice(0,10);}
function today(zone,at=Date.now()){
 const p=Object.fromEntries(formatter(zone).formatToParts(new Date(at)).map(x=>[x.type,x.value]));
 return day(`${p.year}-${p.month}-${p.day}`);
}
function zoneNow(){return Intl.DateTimeFormat().resolvedOptions().timeZone||'UTC';}
function build(data,pageMap,juzMap){
 if(data.surahs.length!==114||data.verses.length!==114||pageMap.length!==604||juzMap.length!==30)throw Error('data shape');
 const ayahs=[],offset=[];
 for(const [i,verses] of data.verses.entries()){
  if(data.surahs[i].n!==i+1||verses.length!==data.surahs[i].ayahs||verses.some(v=>typeof v!=='string'||!v))throw Error('ayah data');
  offset.push(ayahs.length);
  for(let a=1;a<=verses.length;a++)ayahs.push([i+1,a]);
 }
 const N=ayahs.length;if(N!==6236)throw Error('ayah count');
 const order=(s,a)=>Number.isInteger(s)&&Number.isInteger(a)&&a>0&&a<=(data.verses[s-1]?.length||0)?offset[s-1]+a-1:-1;
 const increasing=arr=>arr[0]===0&&arr.every((a,i)=>a>=0&&a<N&&(!i||a>arr[i-1]));
 const pages=pageMap.map(([s,a])=>order(s,a)), juz=juzMap.map(([,s,a])=>order(s,a));
 if(!increasing(pages)||!increasing(juz))throw Error('ayah order');
 const page=n=>{if(!valid(n))return 0;let l=0,r=pages.length;while(l+1<r){const m=(l+r)>>1;if(pages[m]<=n)l=m;else r=m;}return l+1;};
 function valid(n){return Number.isInteger(n)&&n>=0&&n<N;}
 if(juzMap.some(([p],i)=>p!==page(juz[i])))throw Error('juz page');
 function split(first,start,count,wholeJuz){
  if(!valid(first)||!Number.isInteger(start)||!Number.isInteger(count)||count<1||count>365||day(isoDay(start+count-1))===null)throw Error('split');
  if(wholeJuz&&first===0&&count===30)return juz.map((b,i)=>({b,e:(juz[i+1]??N)-1,d:start+i,j:i+1}));
  const p=page(first)-1, total=pages.length-p, used=Math.min(count,total), q=Math.floor(total/used),r=total%used;
  let cursor=p;
  return Array.from({length:used},(_,i)=>{const b=i===0?first:pages[cursor];cursor+=q+(i<r?1:0);return {b,e:(pages[cursor]??N)-1,d:start+i,j:0};});
 }
 const bounds=r=>r&&valid(r.b)&&valid(r.e)&&r.e>=r.b;
 const validDay=d=>Number.isInteger(d)&&d>=day('1000-01-01')&&d<=day('9999-12-31');
 const validPart=r=>bounds(r)&&validDay(r.d)&&Number.isInteger(r.j)&&r.j>=0&&r.j<=30&&(!r.j||(r.b===juz[r.j-1]&&r.e===(juz[r.j]??N)-1))&&(r.s===undefined||valid(r.s)&&r.s>=r.b&&r.s<=r.e);
 function validate(v){
  if(!v||v.v!==1||v.edition!==EDITION||!Number.isSafeInteger(v.rev)||v.rev<1||!Number.isSafeInteger(v.gen)||v.gen<1||!['month','ramadan','custom'].includes(v.kind)||!validDay(v.start)||!validDay(v.end)||v.end<v.start||!Array.isArray(v.done)||!Array.isArray(v.left)||v.done.length+v.left.length>N)throw Error('record');
  formatter(v.zone);
  let next=0,prevDay=v.start;
  for(const r of v.done){if(!validPart(r)||!Number.isSafeInteger(r.g)||r.g<1||r.g>v.gen||!validDay(r.mark)||r.b!==next||r.d<v.start)throw Error('done');next=r.e+1;}
  for(const r of v.left){if(!validPart(r)||r.g!==v.gen||r.b!==next||r.d<prevDay||r.d>v.end)throw Error('left');next=r.e+1;prevDay=r.d;}
  if(next!==N||(!v.left.length&&!v.done.length))throw Error('coverage');
  if(v.last!==null&&(!v.last||!validDay(v.last.mark)||!Number.isInteger(v.last.parts)||v.last.parts<1||v.last.parts>N))throw Error('summary');
  return v;
 }
 function current(v){return v.left[0]||null;}
 function fresh(prior,kind,zone,start,end){
  if(prior?.left.length)throw Error('active');
  const count=end-start+1;
  if(kind==='ramadan'&&![29,30].includes(count)||kind==='month'&&count!==30)throw Error('duration');
  return validate({v:1,edition:EDITION,rev:(prior?.rev||0)+1,kind,zone,start,end,gen:1,done:[],left:split(0,start,count,count===30).map(r=>({...r,g:1})),last:prior?{mark:prior.done.at(-1).mark,parts:prior.done.length}:null});
 }
 function complete(v,mark,spot){
  const r=current(v);if(!r)return v;
  return validate({...v,rev:v.rev+1,done:[...v.done,{...r,...(valid(spot)&&spot>=r.b&&spot<=r.e?{s:spot}:{}),mark}],left:v.left.slice(1)});
 }
 function undo(v){
  if(!v.done.length)return v;
  const {mark,...r}=v.done.at(-1);
  const shift=r.g!==v.gen&&v.left.length>0;
  const left=shift?v.left.map(w=>({...w,d:w.d+1})):v.left;
  return validate({...v,end:v.end+(shift?1:0),rev:v.rev+1,done:v.done.slice(0,-1),left:[{...r,g:v.gen,d:shift?v.left[0].d:Math.min(r.d,v.left[0]?.d??v.end)},...left]});
 }
 function replan(v,start,end){
  const r=current(v);if(!r||start<v.start)throw Error('active');
  const gen=v.gen+1,left=split(r.b,start,end-start+1,false).map(w=>({...w,g:gen}));
  // Retain the existing reading position only in the new portion that contains it.
  for(const row of left){const old=v.left.find(w=>w.s>=row.b&&w.s<=row.e);if(old)row.s=old.s;}
  return validate({...v,rev:v.rev+1,gen,end,left});
 }
 function spot(v,n){
  const r=current(v);if(!r||!valid(n)||n<r.b||n>r.e||r.s===n)return v;
  return {...v,rev:v.rev+1,left:[{...r,s:n},...v.left.slice(1)]};
 }
 function chunk(r,n){const p=page(n);return {p,b:Math.max(r.b,pages[p-1]),e:Math.min(r.e,(pages[p]??N)-1)};}
 function stats(v,d){
  const read=v.done.length?v.done.at(-1).e+1:0;
  return {read,percent:Math.floor(100*read/N),missed:v.left.filter(r=>r.d<d).length,finished:read===N,expired:read<N&&d>v.end};
 }
 return Object.freeze({N,order,page,ayahs,pages,juz,split,validate,current,fresh,complete,undo,replan,spot,chunk,stats});
}
global.MushafiKhatmaEngine=Object.freeze({build,KEY,EDITION,day,isoDay,today,zoneNow});
})(typeof window==='undefined'?globalThis:window);
