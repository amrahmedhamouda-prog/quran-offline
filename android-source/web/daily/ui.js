/* Isolated Your Message Today route. The packaged edition is shared with the Android reminder. */
const MushafiDaily=(()=>{
 const t=(ar,en)=>mlaunchT(ar,en), DAY=86400000, epoch=20819; // 2027-01-01 (Unix civil day).
 const localDay=(d=new Date())=>Math.floor(Date.UTC(d.getFullYear(),d.getMonth(),d.getDate())/DAY);
 const validDay=d=>Number.isInteger(d)&&d>=10957&&d<84006;
 const index=(day,n)=>((day-epoch)%n+n)%n;
 const escape=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
 let edition, rollover, paintedToday, busy=false, statusMessage='', draftTime;
 function data(){
  return edition||(edition=fetch('daily/edition.json').then(async r=>{
   if(!r.ok)throw Error('edition missing');const z=await r.json();
   if(z?.version!==1||z.rows?.length!==48)throw Error('edition invalid');
   return z.rows;
  }).catch(e=>{edition=null;throw e;}));
 }
 function native(){return window.Capacitor?.isNativePlatform?.()&&window.Capacitor?.Plugins?.MushafiDailyReminder;}
 function date(day){return new Intl.DateTimeFormat(mshfUI.language()==='en'?'en-GB':'ar-SA',{calendar:'gregory',timeZone:'UTC',dateStyle:'long'}).format(new Date(day*DAY));}
 function caption(r){return mshfUI.language()==='en'?`${r.en} · Verse ${r.a}`:`${r.name} · الآية ${ard(r.a)}`;}
 function range(r){return r.lo===r.hi?'':t(`التفسير مشترك للآيات من ${ard(r.lo)} إلى ${ard(r.hi)}.`,`This commentary covers verses ${r.lo} to ${r.hi}.`);}
 function shareBody(r){return `رسالتك اليوم | مصحفي الشامل\n\n${r.verse}\n${r.name} · الآية ${ard(r.a)}\n\nالتفسير الميسّر${r.lo===r.hi?'':` (الآيات ${ard(r.lo)} إلى ${ard(r.hi)})`}:\n${r.tafsir}${r.foot?'\n'+r.foot:''}\n\nالمصدر والناشر: موسوعة القرآن الكريم (QuranEnc.com)، الإصدار 1.0.1\n${TAFSIR_BASE}/${r.s}\nنص القرآن: مشروع تنزيل، CC BY 3.0 · https://tanzil.net/`;}
 async function view(day){
  const now=localDay(), d=validDay(day)?day:now, archive=d!==now;
  let r,s,error=false;
  const pair=await Promise.allSettled([data(),native()?.status()]);
  if(pair[0].status==='fulfilled')r=pair[0].value[index(d,48)];
  if(pair[1].status==='fulfilled')s=pair[1].value;else error=true;
  const shareIcon='<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" aria-hidden="true">'+mshfIcons.share+'</svg>';
  const localTime=s?.time?new Intl.DateTimeFormat(mshfUI.language()==='en'?'en-GB':'ar-SA',{timeStyle:'short',timeZone:'UTC'}).format(new Date('2000-01-01T'+s.time+':00Z')):'';
  const state=s?.enabled?(s.canNotify?(s.scheduled?t(`الإشعار مفعّل حوالي ${localTime}.`,`Reminder on, around ${localTime}.`):t('لم تتم جدولة الإشعار. حاول حفظ الوقت مجددًا.','The reminder could not be scheduled. Try saving the time again.')):t('الإشعارات محظورة في إعدادات الهاتف.','Notifications are blocked in phone settings.')):t('الإشعار متوقف.','Reminder off.');
  return `<section class="daily-shell" data-daily-day="${d}" aria-labelledby="daily-title"><button class="ml-back mglass-back" type="button" data-daily-act="back">${mlaunchI('arrow')}${t('رجوع','Back')}</button><header class="daily-hero">${mhomePic('daily','svg')}<div><p class="daily-caption">${escape(date(d))}</p><h1 id="daily-title" tabindex="-1">${t('رسالتك اليوم','Your Message Today')}</h1></div></header>
  ${archive?`<section class="daily-card"><p>${t('هذه رسالة من إشعار سابق.','This message is from an earlier notification.')}</p><button class="daily-button" type="button" data-daily-act="today">${t('عرض رسالتك اليوم','Open Your Message Today')}</button></section>`:''}
  ${r?`<article class="daily-card"><p class="daily-ref mshf-source" dir="${mshfUI.language()==='en'?'ltr':'rtl'}">${escape(caption(r))}</p><blockquote class="daily-ayah mshf-source" lang="ar" dir="rtl">${escape(r.verse)}</blockquote><h2 class="daily-seam">${t('التفسير الميسّر','Tafsir al-Muyassar')}</h2>${range(r)?`<p class="daily-caption">${escape(range(r))}</p>`:''}<p class="daily-source mshf-source" lang="ar" dir="rtl">${escape(r.tafsir)}</p>${r.foot?`<p class="daily-caption mshf-source" lang="ar" dir="rtl">${escape(r.foot)}</p>`:''}<p class="daily-caption daily-credits"><a href="https://tanzil.net/">${t('النص: مشروع تنزيل','Text: Tanzil Project')}</a></p><button class="daily-button daily-main" type="button" data-daily-act="share">${shareIcon}${t('مشاركة الرسالة','Share message')}</button><p class="daily-caption" id="daily-share-note" role="status"></p></article>`:`<section class="daily-card"><p role="status">${t('تعذّر فتح الرسالة المحفوظة.','The offline message could not be opened.')}</p><button type="button" class="daily-button" data-daily-act="retry">${t('إعادة المحاولة','Try again')}</button></section>`}
  <section class="daily-card" aria-labelledby="daily-reminder"><h2 id="daily-reminder">${t('إشعار يومي','Daily notification')}</h2>
  ${s?`<p class="daily-caption">${state} ${t('قد يؤخر أندرويد وصول الإشعار. ظهوره على شاشة القفل حسب إعدادات هاتفك.','Android may deliver it later. Visibility on the lock screen depends on your phone settings.')}</p>
  <div class="daily-controls"><label>${t('وقت الإشعار','Notification time')}<input id="daily-time" type="time" value="${escape(draftTime??s.time??'')}" required></label><button class="daily-button daily-main" type="button" data-daily-act="save">${s.enabled?t('حفظ الوقت','Save time'):t('تفعيل الإشعار','Turn on reminder')}</button>${s.enabled?`<button class="daily-button" type="button" data-daily-act="off">${t('إيقاف','Turn off')}</button>`:''}${!s.canNotify?`<button class="daily-button" type="button" data-daily-act="settings">${t('إعدادات الإشعارات','Notification settings')}</button>`:''}</div>`:`<p class="daily-caption">${error?t('تعذّر قراءة إعدادات الإشعار.','Notification settings could not be read.'):t('متاح في تطبيق أندرويد.','Available in the Android app.')}</p>`}
  <p class="daily-caption" id="daily-live" role="status">${escape(statusMessage)}</p></section></section>`;
 }
 function painted(){
  const section=document.querySelector('.daily-shell');if(!section)return;
  if(paintedToday===undefined){section.querySelector('h1').focus({preventScroll:true});}
  paintedToday=localDay();
  clearTimeout(rollover);
  const now=new Date(), end=new Date(now.getFullYear(),now.getMonth(),now.getDate()+1);
  rollover=setTimeout(refreshDay,Math.max(200,end-now+200));
 }
 function refreshDay(){if(cur.tab==='daily'&&paintedToday!==localDay())void render();}
 function back(){internalBack(()=>go('launcher'));}
 function openToday(){statusMessage='';draftTime=undefined;if(cur.tab==='daily'&&cur.dailyDay==null)void render();else go('daily');}
 function openTap(day){if(!validDay(day)||Math.abs(day-localDay())>32)return;
  if(cur.tab==='daily'&&cur.dailyDay===day)return;
  go('daily',null,day);
 }
 function start(){
  const n=native();if(n){
   // Android's injected bridge returns a listener handle, not a Promise.
   // Normalize both forms without letting a bridge error block UI registration.
   const take=()=>void Promise.resolve().then(()=>n.takeTap()).then(e=>openTap(e?.day)).catch(()=>{});
   void Promise.resolve().then(()=>n.addListener?.('dailyTap',take)).then(take,take);
  }
  document.addEventListener('visibilitychange',()=>{if(!document.hidden){refreshDay();if(cur.tab==='daily'&&n&&!busy)void render();}});
  window.addEventListener('focus',refreshDay);
  document.addEventListener('input',e=>{if(e.target.id==='daily-time')draftTime=e.target.value;});
  document.addEventListener('click',async e=>{
   const node=e.target.closest('[data-daily-act]');if(!node||cur.tab!=='daily')return;
   const action=node.dataset.dailyAct;
   if(action==='back'){paintedToday=undefined;back();return;}
   if(action==='today'){openToday();return;}
   if(action==='retry'){void render();return;}
   if(busy)return;
   const route=cur;busy=true;node.disabled=true;
   try{
    if(action==='share'){
     const day=Number(node.closest('.daily-shell').dataset.dailyDay), r=(await data())[index(day,48)], text=shareBody(r);
     const sender=window.Capacitor?.isNativePlatform?.()&&window.Capacitor?.Plugins?.AyahShare;
     if(sender)await sender.open({text});else if(navigator.share)await navigator.share({text});
     else if(navigator.clipboard){await navigator.clipboard.writeText(text);const note=document.querySelector('#daily-share-note');if(note&&cur===route)note.textContent=t('اتنسخت الرسالة. الصقها في التطبيق اللي تختاره.','Message copied. Paste it into the app you choose.');}
     else throw Error('share unavailable');
     return;
    }
    if(!n)return;
    if(action==='settings'){await n.openSettings();return;}
    let outcome;
    if(action==='off'){outcome=await n.disable();statusMessage=t('اتوقف الإشعار اليومي.','Daily notification turned off.');}
    if(action==='save'){
     const time=document.querySelector('#daily-time');if(!time.reportValidity())return;
     outcome=await n.enable({time:time.value,lang:mshfUI.language()});
     if(outcome.enabled)draftTime=undefined;
     statusMessage=!outcome.canNotify?t('اسمح بالإشعارات من إعدادات الهاتف ثم جرّب مرة ثانية.','Allow notifications in phone settings, then try again.'):
      outcome.scheduled?t('اتحفظ وقت الإشعار.','Notification time saved.'):
      t('تعذّر حفظ الإشعار. حاول مرة ثانية.','Could not schedule the notification. Try again.');
    }
    if(outcome&&cur===route){await render();document.querySelector(`[data-daily-act="${action==='off'?'save':action}"]`)?.focus({preventScroll:true});}
   }catch(err){
    if(cur!==route||err?.name==='AbortError')return;
    if(action==='share'){const note=document.querySelector('#daily-share-note');if(note)note.textContent=t('تعذّر فتح المشاركة.','Could not open sharing.');}
    else{statusMessage=t('تعذّر تغيير الإشعار. حاول مرة ثانية.','Could not change the notification. Try again.');const note=document.querySelector('#daily-live');if(note)note.textContent=statusMessage;}
   }finally{node.disabled=false;busy=false;}
  });
 }
 return {openToday,validDay,localDay,index,view,painted,start};
})();
