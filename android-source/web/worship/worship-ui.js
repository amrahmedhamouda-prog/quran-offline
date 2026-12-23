(function(g){'use strict';
 const t=(a,b)=>mlaunchT(a,b);
 const native=()=>g.Capacitor?.isNativePlatform?.()&&g.Capacitor?.isPluginAvailable?.('MushafiWorship')?g.Capacitor.Plugins.MushafiWorship:null;
 let readPending, planPending, readJob=false, planJob=false, prayerTurn=0, made=null, opening=false, tapAgain=false, reminderInit=false;
 const language=()=>mshfUI.language();
 const arName=(s)=>DATA.surahs[s-1]?.name??'', enName=(s)=>DATA.surahs[s-1]?.en??'';
 function widgetHint(){return native()?`<details class="mpr-source wr-widget-hint"><summary>${t('ويدجت مواقيت الصلاة','Prayer times widget')}</summary><p>${t('من شاشة أندرويد الرئيسية اضغط مطوّلًا على مكان فاضي، ثم الأدوات المصغّرة، ثم مصحفي الشامل. اختار مواقيت الصلاة أو تابع القراءة أو ورد اليوم.','Press and hold an empty spot on the Android home screen. Open Widgets, find Mushafi Al-Shamel, and choose Prayer times, Continue reading, or Today’s portion.')}</p></details>`:'';}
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
 function syncResume(){const n=native();if(!n)return;const m=latest(),p=m?{ar:arName(m.s),en:enName(m.s),...(m.kind==='verse'?{verse:m.verse}:{page:m.page})}:{};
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
  const goal=`${key}|${profile?.generated??''}`;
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
   if(!force&&same&&age>=0&&age<28)return;
   if(!same)await publish({});
   const month={zone:p.zone,name:String(p.name||'').slice(0,42),fingerprint,generated:profile.generated,days:{}};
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
    if(k?.ready){go('khatma-read',k.ref);return;}
    if(key==='portion'||k?.hasPlan){go('khatma');return;}
   }
   const m=latest();if(m?.kind==='page'){resumeMadinah();return;}
   if(m?.kind==='verse'){await openSurah(m.s,m.verse);return;}
   go('quran');return;
  }
  const mode=['hawqala','tasbih','garden'].includes(key)?'tasbih':['morning','evening','duas'].includes(key)?key:null;
  if(!mode)return;
  if(cur.tab!=='adhkar')go('adhkar');
  if(adhMode!==mode){adhStop();mshfAdhNav.cancel();adhMode=mode;navRecord();}
  if(mode==='tasbih'){tasbihView=key==='garden'?'garden':'tracked';if(key==='hawqala')dhikrChoice='treasure';if(key==='tasbih')dhikrChoice='subhan';if(!mshfTasbihChoices().some(x=>x[0]===dhikrChoice))dhikrChoice='words';}
  window.scrollTo(0,0);await render();
 }
 async function tap(){const n=native();if(!n)return;tapAgain=true;if(opening)return;opening=true;
  try{while(tapAgain){tapAgain=false;for(;;){const e=await n.takeTap();if(!e?.route)break;await route(e.route);}}}
  catch(_){}finally{opening=false;if(tapAgain)queueMicrotask(()=>void tap());}}
 function onWake(){const n=native();if(!n||document.hidden)return;void n.setLanguage({lang:language()}).catch(()=>{});if(!reminderInit){reminderInit=true;void Promise.resolve().then(()=>n.initializeReminders({lang:language()})).catch(()=>{reminderInit=false;});}syncResume();void prayer();void tap();}
 function start(){const n=native();if(!n)return;
  void Promise.resolve().then(()=>n.addListener?.('worshipTap',tap)).then(tap,tap);
  window.addEventListener('focus',onWake);
  document.addEventListener('visibilitychange',onWake);
  document.addEventListener('click',e=>{
   if(e.target.closest('[data-app-language-choice]'))queueMicrotask(onWake);
  });
  onWake();setTimeout(()=>void MushafiKhatmaUI.refresh(),250);
 }
 g.MushafiWorshipUI=Object.freeze({start,widgetHint,prayer,markVerse,markPage,plan,onWake});
})(globalThis);
