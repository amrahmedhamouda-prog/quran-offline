(function(g){'use strict';
 const t=(a,b)=>mlaunchT(a,b);
 const native=()=>g.Capacitor?.isNativePlatform?.()&&g.Capacitor?.isPluginAvailable?.('MushafiWorship')?g.Capacitor.Plugins.MushafiWorship:null;
 let readPending, planPending, readJob=false, planJob=false, prayerTurn=0, made=null, opening=false, tapAgain=false, reminderInit=false;
 const language=()=>mshfUI.language();
 const arName=(s)=>DATA.surahs[s-1]?.name??'', enName=(s)=>DATA.surahs[s-1]?.en??'';
 function widgetHint(){return native()?`<details class="mpr-source wr-widget-hint"><summary>${t('أداة مواقيت الصلاة المصغّرة','Prayer times widget')}</summary><p>${t('اضغط مطوّلًا على مساحة فارغة في شاشة أندرويد الرئيسية، ثم اختر «الأدوات المصغّرة» ثم «مصحفي الشامل». اختر «مواقيت الصلاة» أو «تابع القراءة» أو «ورد اليوم».','Press and hold an empty spot on the Android home screen. Open Widgets, find Mushafi Al-Shamel, and choose Prayer times, Continue reading, or Today’s portion.')}</p></details>`:'';}
 function latest(){
  const mark=store.get('worship-last-reading-v1',null),last=validLast(state.last);
  if(mark?.kind==='page'&&validMadinahPage(mark.page))return mark;
  if(last)return {kind:'verse',s:last.s,verse:last.a};
  // An old build did not keep timestamps across both readers. Do not invent a verse for a scanned page.
  const pos=store.get(madinaPositionKey,null);
  return pos&&validMadinahPage(pos.page)?{kind:'page',page:pos.page,s:(MADINA_SHARP_VECTOR?MADINA_VECTOR_INFO:MADINAH_CLASSIC_MAP[0])[pos.page-1][0]}:null;
 }
 async function syncSlot(kind){
  const n=native();if(!n)return;
  if(kind==='resume'?readJob:planJob)return;
  if(kind==='resume')readJob=true;else planJob=true;
  try{for(;;){
   const p=kind==='resume'?readPending:planPending;if(p===undefined)break;
   if(kind==='resume')readPending=undefined;else planPending=undefined;
   try{await n.publishReading({kind,data:JSON.stringify(p)});}catch(_){if(kind==='resume')resumeSent='';else portionSent='';}
  }}finally{if(kind==='resume')readJob=false;else planJob=false;}
 }
 let resumeSent='', portionSent='';
 function excerpt(text){
  if(typeof text!=='string')return '';
  const words=text.trim().split(/\s+/u).filter(Boolean),kept=[];
  for(const word of words){if(kept.length===7||[...kept,word].join(' ').length>115)break;kept.push(word);}
  return kept.length?kept.join(' ')+(kept.length<words.length?'…':''):'';
 }
 const dhikrKey='worship-last-dhikr-v1';
 function dhikrPosition(m){
  if(!m||!['morning','evening'].includes(m.group)||typeof m.id!=='string')return null;
  const index=ADH_DATA[m.group].indexOf(m.id);
  return index>=0&&Object.hasOwn(ADH_DATA.entries,m.id)?{group:m.group,id:m.id,index}:null;
 }
 function dhikrCopy(m){
  const item=ADH_DATA.entries[m.id];
  if(Array.isArray(item.text))return m.id==='sel-fatiha'?DATA.verses[0][0]:DATA.basmalah;
  const range=item.quranSlice||item.quranRange||item.quranVerse;
  if(!range)return item.text;
  const verse=DATA.verses[range[0]-1]?.[range[1]-1]||'';
  if(item.quranSlice)return verse.split(' ').slice(range[2],range[3]??undefined).join(' ');
  if(item.quranVerse&&item.preface)return item.preface;
  return verse;
 }
 let dhikrSent,dhikrPending,dhikrBusy=false;
 async function flushDhikr(n){
  if(dhikrBusy)return;
  dhikrBusy=true;
  try{while(dhikrPending!==undefined){const data=dhikrPending;dhikrPending=undefined;
   try{await n.publishDhikr({data});}catch(_){if(dhikrSent===data)dhikrSent=undefined;}
  }}finally{dhikrBusy=false;}
 }
 function syncDhikr(){
  const n=native();if(!n||typeof n.publishDhikr!=='function')return;
  const m=dhikrPosition(store.get(dhikrKey,null)),snippet=m?excerpt(dhikrCopy(m)):'';
  const data=JSON.stringify(snippet?{group:m.group,id:m.id,snippet}:{});
  if(data===dhikrSent)return;
  dhikrSent=data;dhikrPending=data;void flushDhikr(n);
 }
 function markDhikr(card){
  if(!native()||document.hidden)return;
  const m=dhikrPosition(card);if(!m)return;
  const saved=store.get(dhikrKey,null);
  if(saved?.group!==m.group||saved.id!==m.id){store.set(dhikrKey,{group:m.group,id:m.id});}
  syncDhikr();
 }
 function syncResume(){const n=native();if(!n)return;const m=latest(),p=m?{ar:arName(m.s),en:enName(m.s),...(m.kind==='verse'?{verse:m.verse,snippet:excerpt(DATA.verses[m.s-1]?.[m.verse-1])}:{page:m.page})}:{};
  const value=JSON.stringify(p);if(value!==resumeSent){resumeSent=value;readPending=p;void syncSlot('resume');}}
 function markVerse(s,a){if(!native())return;const prev=store.get('worship-last-reading-v1',null);
  if(prev?.kind==='verse'&&prev.s===s&&prev.verse===a)return;store.set('worship-last-reading-v1',{kind:'verse',s,verse:a});syncResume();}
 function markPage(page,s){if(!native())return;const prev=store.get('worship-last-reading-v1',null);
  if(prev?.kind==='page'&&prev.page===page&&prev.s===s)return;store.set('worship-last-reading-v1',{kind:'page',s,page});syncResume();}
 function plan(snapshot){if(!native()||!snapshot)return;
  const value=JSON.stringify(snapshot);if(value!==portionSent){portionSent=value;planPending=snapshot;void syncSlot('portion');}}
 async function prayer(force=false){
  const n=native();if(!n)return;
  const p=mshfPrayerRead(),ok=MushafiSolar.location(p), now=Date.now();
  const profile=ok&&MushafiWidgetSync.worker(adhan,p,now);
  const key=ok?JSON.stringify([p.lat,p.lon,p.name??'',p.zone,p.method,!!p.hanafi,!!p.ramadan]):'';
  const keyOf=v=>JSON.stringify([v.lat,v.lon,v.name??'',v.zone,v.method,!!v.hanafi,!!v.ramadan]);
  const list=ok&&MushafiWidgetSync.generic(p.name)?await mshfCitiesLoad().catch(()=>null):null;
  if(ok&&keyOf(mshfPrayerRead())!==key)return; // A location changed while the offline catalog loaded.
  const widgetName=ok?MushafiWidgetSync.displayName(p,list,language()==='en').slice(0,42):'';
  const goal=`${key}|${profile?.generated??''}|${widgetName}`;
  if(made===goal&&!force)return;
  made=goal;const turn=++prayerTurn,publish=data=>n.publishPrayer({data:JSON.stringify(data)});
  try{
   if(!ok){await publish({});return;}
   const bytes=new TextEncoder().encode(key), h=await crypto.subtle.digest('SHA-256',bytes);
   if(turn!==prayerTurn)return;
   const fingerprint=Array.from(new Uint8Array(h),b=>b.toString(16).padStart(2,'0')).join('');
   const latest=await n.widgetState(),same=latest?.fingerprint===fingerprint;
   if(turn!==prayerTurn)return;
   const age=(Date.parse(profile.generated)-Date.parse(latest?.generated))/86400000;
   if(same&&age>=0&&age<28&&typeof n.publishWidgetName==='function'){
    if(latest?.widgetName!==widgetName)await n.publishWidgetName({fingerprint,widgetName});
    if(!force)return;
   }
   if(!same)await publish({});
   const month={zone:p.zone,name:String(p.name||'').slice(0,42),widgetName,fingerprint,generated:profile.generated,days:{}};
   let i=-2;
   while(i<400&&turn===prayerTurn){
    const stop=Math.min(i+14,400);
    for(;i<stop;i++){const r=profile.row(i);if(r)month.days[r[0]]=r[1];}
    if(!same&&i===12)await publish({...month,generated:'1970-01-01'}); // Rebuild if backgrounding interrupts this pass.
    if(i<400)await new Promise(resolve=>setTimeout(resolve,4));
   }
   if(turn===prayerTurn)await publish(month);
  }catch(_){if(turn===prayerTurn)made=null;}
 }
 async function route(key){
  if(key==='prayer'){mshfPrayerTab='times';mshfPrayerConfig=!mshfPrayerProfiles();if(cur.tab==='prayer')void render();else go('prayer');return;}
  if(key==='continue'||key==='reading'||key==='portion'){
   if(key==='reading'||key==='portion'){
    await MushafiKhatmaUI.refresh();const k=MushafiKhatmaUI.widgetRoute();
    if(k?.ready){go('khatma-read',k.ref,null,k.plan);return;}
    if(key==='portion'||k?.hasPlan){go('khatma');return;}
   }
   const m=latest();if(m?.kind==='page'){resumeMadinah();return;}
   if(m?.kind==='verse'){await openSurah(m.s,m.verse);return;}
   go('quran');return;
  }
  const goMap={quran:'quran',listen:'listen',downloads:'dls',daily:'daily',search:'find',khatma:'khatma',adhkar:'adhkar',timer:'timer'};
  if(Object.hasOwn(goMap,key)){go(goMap[key]);return;}
  const preset=/^timer(15|30|60)$/.exec(key);
  if(preset){go('timer');setTimeout(()=>{const el=document.querySelector(`input[name="sleep-minutes"][value="${preset[1]}"]`);if(el&&!el.disabled){el.checked=true;el.dispatchEvent(new Event('change',{bubbles:true}));}},450);return;}
  const resume=key==='adhcontinue'?dhikrPosition(store.get(dhikrKey,null)):null;
  if(key==='adhcontinue'&&!resume){go('adhkar');return;}
  const mode=resume?.group||(['hawqala','tasbih','garden'].includes(key)?'tasbih':['morning','evening','duas'].includes(key)?key:null);
  if(!mode)return;
  if(cur.tab!=='adhkar')go('adhkar');
  if(adhMode!==mode){adhStop();mshfAdhNav.cancel();adhMode=mode;navRecord();}
  if(resume)mshfAdhIndex[mode]=resume.index;
  if(mode==='tasbih'){tasbihView=key==='garden'?'garden':'tracked';if(key==='hawqala')dhikrChoice='treasure';if(key==='tasbih')dhikrChoice='subhan';if(!mshfTasbihChoices().some(x=>x[0]===dhikrChoice))dhikrChoice='words';}
  window.scrollTo(0,0);await render();
 }
 async function tap(){const n=native();if(!n)return;tapAgain=true;if(opening)return;opening=true;
  try{while(tapAgain){tapAgain=false;for(;;){const e=await n.takeTap();if(!e?.route)break;await route(e.route);}}}
  catch(_){}finally{opening=false;if(tapAgain)queueMicrotask(()=>void tap());}}
 function onWake(){const n=native();if(!n||document.hidden)return;void n.setLanguage({lang:language()}).catch(()=>{});if(!reminderInit){reminderInit=true;void Promise.resolve().then(()=>n.initializeReminders({lang:language()})).catch(()=>{reminderInit=false;});}syncResume();syncDhikr();void prayer();void tap();}
 function start(){const n=native();if(!n)return;
  void Promise.resolve().then(()=>n.addListener?.('worshipTap',tap)).then(tap,tap);
  window.addEventListener('focus',onWake);
  document.addEventListener('visibilitychange',onWake);
  document.addEventListener('click',e=>{
   if(e.target.closest('[data-app-language-choice]'))queueMicrotask(onWake);
  });
  onWake();setTimeout(()=>void MushafiKhatmaUI.refresh(),250);
 }
 g.MushafiWorshipUI=Object.freeze({start,widgetHint,prayer,markVerse,markPage,markDhikr,plan,onWake});
})(globalThis);
