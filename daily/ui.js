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
 const pngHead='data:image/png;base64,';
 const arDigits=n=>String(n).replace(/\d/g,d=>'٠١٢٣٤٥٦٧٨٩'[Number(d)]);
 function messageImage(row,day){
  const canvas=document.createElement('canvas'),ctx=canvas.getContext('2d');if(!ctx)throw Error('Canvas unavailable');
  const W=1080,limit=866;canvas.width=W;
  const wrap=(text,font)=>{
   ctx.font=font;const words=String(text).trim().split(/\s+/u),lines=[];let line='';
   for(const word of words){if(ctx.measureText(word).width>limit)throw Error('Text exceeds image width');const next=line?`${line} ${word}`:word;if(line&&ctx.measureText(next).width>limit){lines.push(line);line=word;}else line=next;}
   if(line)lines.push(line);if(lines.join(' ')!==words.join(' '))throw Error('Text changed');return lines;
  };
  const ayahFont='63px AmiriQuran',tafsirFont='40px QuranNotoSans',noteFont='31px QuranNotoSans';
  const run=(text,font,step,color,direction='rtl')=>({font,step,color,direction,lines:wrap(text,font)});
  const ref=`${row.name} · الآية ${arDigits(row.a)}`;
  const foot=row.foot?run(row.foot,noteFont,47,'#514c3c'):null;
  const scope=row.lo!==row.hi?run(`التفسير مشترك للآيات من ${arDigits(row.lo)} إلى ${arDigits(row.hi)}.`,noteFont,47,'#514c3c'):null;
  const verse=run(row.verse,ayahFont,104,'#153e36'),tafsir=run(row.tafsir,tafsirFont,67,'#23342d');
  // Match the Android image-sharing bridge: 1080px wide, 900–4096px tall.
  const contentHeight=543+verse.lines.length*verse.step+tafsir.lines.length*tafsir.step+(scope?.lines.length||0)*47+(foot?.lines.length||0)*47;
  const H=Math.max(900,contentHeight);
  if(H>4096)throw Error('Image height');canvas.height=H;
  const grad=ctx.createLinearGradient(0,0,0,H);grad.addColorStop(0,'#fcf7e9');grad.addColorStop(1,'#f3ead9');ctx.fillStyle=grad;ctx.fillRect(0,0,W,H);
  ctx.strokeStyle='#bb9253';ctx.lineWidth=3;ctx.strokeRect(31,31,W-62,H-62);ctx.lineWidth=1;ctx.strokeRect(40,40,W-80,H-80);
  ctx.fillStyle='#17493e';ctx.fillRect(41,41,W-82,170);
  const center=(value,y,font,color,direction='rtl')=>{ctx.direction=direction;ctx.textAlign='center';ctx.textBaseline='alphabetic';ctx.font=font;ctx.fillStyle=color;if(ctx.measureText(value).width>limit)throw Error('Image label exceeds width');ctx.fillText(value,W/2,y);};
  center('رسالتك اليوم',115,'bold 53px QuranNotoSans','#fff5d9');
  const arDate=new Intl.DateTimeFormat('ar-SA',{calendar:'gregory',timeZone:'UTC',dateStyle:'long'}).format(new Date(day*DAY));
  center(arDate,164,'30px QuranNotoSans','#ecdbab');
  const inset=Math.floor((H-contentHeight)/2);
  center(ref,275+inset,'bold 36px QuranNotoSans','#286252');
  let y=295+inset;
  const paint=block=>{for(const line of block.lines){y+=block.step;center(line,y,block.font,block.color,block.direction);}};
  paint(verse);y+=37;ctx.strokeStyle='#bb9253';ctx.beginPath();ctx.moveTo(298,y);ctx.lineTo(782,y);ctx.stroke();
  y+=70;center('التفسير الميسّر',y,'bold 44px QuranNotoSans','#246251');if(scope)paint(scope);paint(tafsir);if(foot)paint(foot);
  if(y>H-135)throw Error('Image footer overlap');
  center('مصحفي الشامل',H-96,'bold 32px QuranNotoSans','#286252');
  center('Quran text: Tanzil Project • CC BY 3.0 • tanzil.net/docs/text_license',H-58,'24px sans-serif','#514c3c','ltr');
  const image=canvas.toDataURL('image/png');if(!image.startsWith(pngHead)||image.length>4*1024*1024)throw Error('Image size');return image;
 }
 async function shareDailyImage(row,day){
  const fonts=await Promise.all([document.fonts.load('63px AmiriQuran',row.verse),document.fonts.load('40px QuranNotoSans','التفسير الميسّر')]);
  if(fonts.some(f=>!f.length))throw Error('Arabic font unavailable');
  const data=messageImage(row,day),png=data.slice(pngHead.length);
  const bridge=window.Capacitor?.isNativePlatform?.()&&window.Capacitor?.Plugins?.MushafiTools;
  if(bridge?.shareAyahPng){await bridge.shareAyahPng({png});return;}
  const file=new File([Uint8Array.from(atob(png),x=>x.charCodeAt(0))],`mushafi-daily-${new Date(day*DAY).toISOString().slice(0,10)}.png`,{type:'image/png'});
  if(navigator.canShare?.({files:[file]})){await navigator.share({files:[file]});return;}
  const url=URL.createObjectURL(file),link=document.createElement('a');link.href=url;link.download=file.name;try{link.click();}finally{setTimeout(()=>URL.revokeObjectURL(url),30000);}
 }
 async function view(day){
  const now=localDay(), d=validDay(day)?day:now, archive=d!==now;
  let r,s,error=false;
  const pair=await Promise.allSettled([data(),native()?.status()]);
  if(pair[0].status==='fulfilled')r=pair[0].value[index(d,48)];
  if(pair[1].status==='fulfilled')s=pair[1].value;else error=true;
  const shareIcon='<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" aria-hidden="true">'+mshfIcons.share+'</svg>';
  const formatTime=value=>/^([01][0-9]|2[0-3]):[0-5][0-9]$/.test(value||'')?new Intl.DateTimeFormat(mshfUI.language()==='en'?'en-GB':'ar-SA',{timeStyle:'short',timeZone:'UTC'}).format(new Date('2000-01-01T'+value+':00Z')):'';
  const localTime=formatTime(s?.effectiveTime||s?.time);
  const shifted=s?.scheduled&&s?.enabled&&s?.effectiveTime&&s.effectiveTime!==s.time;
  const spacing=shifted?t(`وقتك المختار: ${formatTime(s.time)}. عُدّل موعد هذا الإشعار لتجنّب تزامنه مع تذكير آخر.`,`Your chosen time: ${formatTime(s.time)}. This notification was moved to avoid another reminder.`):'';
  const state=s?.enabled?(s.canNotify?(s.scheduled?t(`الإشعار مفعّل حوالي ${localTime}.`,`Reminder on, around ${localTime}.`):t('لم تتم جدولة الإشعار. حاول حفظ الوقت مجددًا.','The reminder could not be scheduled. Try saving the time again.')):t('الإشعارات محظورة في إعدادات الهاتف.','Notifications are blocked in phone settings.')):t('الإشعار متوقف.','Reminder off.');
  return `<section class="daily-shell" data-daily-day="${d}" aria-labelledby="daily-title"><button class="ml-back mglass-back" type="button" data-daily-act="back">${mlaunchI('arrow')}${t('رجوع','Back')}</button><header class="daily-hero">${mhomePic('daily','svg')}<div><p class="daily-caption">${escape(date(d))}</p><h1 id="daily-title" tabindex="-1">${t('رسالتك اليوم','Your Message Today')}</h1></div></header>
  ${archive?`<section class="daily-card"><p>${t('هذه رسالة من إشعار سابق.','This message is from an earlier notification.')}</p><button class="daily-button" type="button" data-daily-act="today">${t('عرض رسالتك اليوم','Open Your Message Today')}</button></section>`:''}
  ${r?`<article class="daily-card"><p class="daily-ref mshf-source" dir="${mshfUI.language()==='en'?'ltr':'rtl'}">${escape(caption(r))}</p><blockquote class="daily-ayah mshf-source" lang="ar" dir="rtl">${escape(r.verse)}</blockquote><h2 class="daily-seam">${t('التفسير الميسّر','Tafsir al-Muyassar')}</h2>${range(r)?`<p class="daily-caption">${escape(range(r))}</p>`:''}<p class="daily-source mshf-source" lang="ar" dir="rtl">${escape(r.tafsir)}</p>${r.foot?`<p class="daily-caption mshf-source" lang="ar" dir="rtl">${escape(r.foot)}</p>`:''}<button class="daily-button daily-main" type="button" data-daily-act="share">${shareIcon}${t('مشاركة الرسالة','Share message')}</button><p class="daily-caption" id="daily-share-note" role="status"></p></article>`:`<section class="daily-card"><p role="status">${t('تعذّر فتح الرسالة المحفوظة.','The offline message could not be opened.')}</p><button type="button" class="daily-button" data-daily-act="retry">${t('إعادة المحاولة','Try again')}</button></section>`}
  <section class="daily-card" aria-labelledby="daily-reminder"><h2 id="daily-reminder">${t('إشعار يومي','Daily notification')}</h2>
  ${s?`<p class="daily-caption">${state} ${t('قد يؤخر أندرويد وصول الإشعار. ظهوره على شاشة القفل حسب إعدادات هاتفك.','Android may deliver it later. Visibility on the lock screen depends on your phone settings.')}</p>
  ${spacing?`<p class="daily-caption" id="daily-spacing-note">${escape(spacing)}</p>`:''}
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
     const note=node.closest('.daily-card').querySelector('#daily-share-note');if(note)note.textContent='';
     const day=Number(node.closest('.daily-shell').dataset.dailyDay), r=(await data())[index(day,48)];
     await shareDailyImage(r,day);
     return;
    }
    if(!n)return;
    if(action==='settings'){await n.openSettings();return;}
    let outcome;
    if(action==='off'){outcome=await n.disable();statusMessage=t('أُوقف الإشعار اليومي.','Daily notification turned off.');}
    if(action==='save'){
     const time=document.querySelector('#daily-time');if(!time.reportValidity())return;
     outcome=await n.enable({time:time.value,lang:mshfUI.language()});
     if(outcome.enabled)draftTime=undefined;
     statusMessage=!outcome.canNotify?t('اسمح بالإشعارات من إعدادات الهاتف ثم جرّب مرة ثانية.','Allow notifications in phone settings, then try again.'):
      outcome.scheduled?t('حُفظ وقت الإشعار.','Notification time saved.'):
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
