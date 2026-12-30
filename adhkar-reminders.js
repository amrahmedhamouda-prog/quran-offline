(() => {
'use strict';
const plugin=()=>window.Capacitor?.isNativePlatform?.()&&window.Capacitor?.isPluginAvailable?.('MushafiAdhkarReminders')?window.Capacitor.Plugins.MushafiAdhkarReminders:null;
const phr=["سُبْحَانَ اللَّهِ وَبِحَمْدِهِ", "سُبْحَانَ اللَّهِ", "أَسْتَغْفِرُ اللَّهَ وَأَتُوبُ إِلَيْهِ", "اللَّهُمَّ اغْفِرْ لِي وَارْحَمْنِي وَاهْدِنِي وَارْزُقْنِي", "الْحَمْدُ لِلَّهِ", "لَا إِلَهَ إِلَّا اللَّهُ", "اللَّهُ أَكْبَرُ", "لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللَّهِ", "سُبْحَانَ اللَّهِ الْعَظِيمِ وَبِحَمْدِهِ", "رَبِّ اغْفِرْ لِي وَتُبْ عَلَيَّ إِنَّكَ أَنْتَ التَّوَّابُ الرَّحِيمُ"];
const sounds=[['short','صلى الله عليه وسلم · تسجيل قصير','Short recording'],['open-dua','اللهم صل وسلم على نبينا محمد · محمد جمعة','Muhammad Jumah'],['generated-1','صلى الله عليه وسلم · صوت مولّد ١','Generated voice 1'],['generated-2','اللهم صل وسلم على نبينا محمد · صوت مولّد ٢','Generated voice 2'],['generated-3','اللهم صل على محمد وعلى آل محمد · صوت مولّد ٣','Generated voice 3'],['generated-4','اللهم صل وسلم وبارك على سيدنا محمد · صوت مولّد ٤','Generated voice 4']];
const en=()=>document.documentElement.lang==='en';
const tr=(ar, english)=>en()?english:ar;
const id='mushafi-adhkar-reminders';
const mins=n=>`${String(Math.floor(n/60)).padStart(2,'0')}:${String(n%60).padStart(2,'0')}`;
const minute=s=>/^\d\d:\d\d$/.test(s)?Number(s.slice(0,2))*60+Number(s.slice(3)):NaN;
const options=(pairs,n)=>pairs.map(([val,ar,eng])=>`<option value="${val}"${val===n?' selected':''}>${tr(ar,eng)}</option>`).join('');
const checkbox=(name,title,on,disabled=false)=>`<label class="mar-check"><input type="checkbox" name="${name}" ${on?'checked':''} ${disabled?'disabled':''}><span>${title}</span></label>`;
const time=(name,title,num)=>`<label class="mar-row"><span>${title}</span><input type="time" required name="${name}" value="${mins(num)}" dir="ltr"></label>`;
const button=(action,name)=>`<button type="button" data-mar="${action}">${name}</button>`;
const esc=v=>String(v).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const voicedList=()=>Array.isArray(window.MushafiFloatingAudioCatalogue)?window.MushafiFloatingAudioCatalogue:[];
function voiced(){
 const list=voicedList();
 if(!list.length)return '';
 const rows=list.map(v=>`<div><span><b lang="ar" dir="rtl">${esc(v.label||'')}</b></span><button type="button" data-adhkar-audio="${esc(v.key)}">${tr('استماع','Listen')}</button></div>`).join('');
 return `<section data-mar-voiced aria-labelledby="mar-voiced-title"><h3 id="mar-voiced-title">${tr('الأذكار المسموعة','Voiced adhkar')}</h3>
 <p>${tr('تسع تسجيلات بصوت محمد جمعة، محفوظة داخل التطبيق وتعمل من سماعة الهاتف.','Nine recordings by Mohamed Gomaa, stored inside the app and played through the phone speaker.')}</p>
 <div class="mshf-adhan-media" id="mshf-adhkar-audio-list">${rows}</div>
 <div id="mshf-voiced-settings"></div>
 <p id="mshf-voiced-status" role="status"></p>
 <p id="mshf-adhkar-audio-note" role="status"></p></section>`;
}
const mshfGapFix=state=>{
 if(!state||!state.overlayAutomatic||!state.overlay||!state.salawat)return null;
 const os=Number(state.overlayStart),op=Number(state.overlayPeriod),vs=Number(state.start),vp=Number(state.period);
 if(![os,op,vs,vp].every(Number.isFinite)||op<5||vp<5)return null;
 const onCard=m=>((m-os)%op+op)%op===0;
 const span=Math.max(1,Math.min(state.end>state.start?state.end-state.start:1440,1440));
 const offsets=op===vp?[Math.floor(op/2)]:[...Array(op)].map((_,i)=>i+1);
 for(const off of offsets){
  const cand=(vs+off)%1440;let ok=true;
  for(let m=cand;m<cand+span;m+=vp){if(onCard(m%1440)){ok=false;break;}}
  if(ok)return cand===vs?null:{start:cand};
 }
 return null;
};
const markup=()=>plugin()?`<details class="card settings-card mar" id="${id}"><summary>${tr('الأذكار على الشاشة','On-screen adhkar')}</summary><div data-mar-body></div></details>`:'';
const updateOverlayPermission=(form,s)=>{
 const show=form.elements.overlay, allowed=s.overlaySupported&&s.overlayPermission;
 if(allowed&&show.disabled)show.checked=!!s.overlay;
 else if(!allowed)show.checked=false;
 show.disabled=!allowed;
 form.querySelector('[data-mar-overlay-prompt]').hidden=!s.overlaySupported||!!s.overlayPermission;
 const hint=form.querySelector('[data-mar-power-status]');
 hint.textContent=s.backgroundRestricted?tr('الهاتف يقيّد عمل مصحفي في الخلفية. يمكنك تجربة البطاقة هنا، لكن قد تتأخر التذكيرات أو لا تصل.','The phone restricts Mushafi in the background. You can try the card here, but scheduled reminders may be delayed or may not arrive.'):'';
 hint.hidden=!hint.textContent;
};
const overlayTestMessage=(reason)=>({
 permission:tr('اسمح بالظهور فوق التطبيقات، ثم أعد التجربة.','Allow display over other apps, then try again.'),
 unsupported:tr('تجربة البطاقة العائمة تتطلّب أندرويد ١١ أو أحدث.','Testing the floating card requires Android 11 or later.'),
 busy:tr('توجد بطاقة أخرى مفتوحة. أغلقها أو انتظر اختفاءها، ثم أعد التجربة.','Another card is already open. Close it or wait for it to disappear, then try again.'),
 screen:tr('افتح قفل الشاشة ثم أعد التجربة.','Unlock the screen, then try again.'),
 display:tr('تعذّر تجهيز شاشة البطاقة. أعد التجربة. رمز الحالة: D1.','Could not prepare the card display. Try again. Code: D1.'),
 window:tr('تعذّر فتح نافذة البطاقة رغم وجود الإذن. رمز الحالة: D2.','The card window could not open even though permission is on. Code: D2.'),
 watch:tr('تعذّر تفعيل الإخفاء الآمن للبطاقة. رمز الحالة: D3.','The card could not set up safe dismissal. Code: D3.'),
 no_frame:tr('لم يؤكّد الهاتف ظهور البطاقة. أعد التجربة؛ وإذا تكرّرت المشكلة، أرسل رمز D4.','The phone did not confirm the card appeared. Try again; if it still fails, share code D4.'),
 drawn:tr('تأكّد عرض البطاقة. اضغط عليها لإخفائها.','The card rendered. Tap it to dismiss.'),
}[reason]||tr('تعذّر عرض البطاقة. أعد التجربة.','Could not display the card. Try again.'));
let epoch=0,previewActive=false;
const stopSample=async()=>{if(!previewActive)return;previewActive=false;await plugin()?.stopPreview();};
const load=async panel=>{ const now=++epoch,body=panel.querySelector('[data-mar-body]');
 try {const state=await plugin().getState();if(now!==epoch||!panel.isConnected)return;
  try{const fixed=mshfGapFix(state);if(fixed){const saved=await plugin().saveUnified(fixed);Object.assign(state,saved);}}catch(_){}
  paint(panel,state);}
 catch{if(now===epoch&&panel.isConnected)body.textContent=tr('تعذّر فتح إعدادات التذكير.','Could not open reminder settings.');}
};
function paint(panel,s){
 const content=panel.querySelector('[data-mar-body]');
 if(!s.supported){content.textContent=tr('يتطلّب التذكير أندرويد ٨ أو أحدث.','Reminders require Android 8 or later.');return;}
 const initial=Array.isArray(s.selected)?s.selected:[];
 let draft=[...initial];
 content.innerHTML=`<form class="mar-main">
 <h3>${tr('البطاقة العائمة','Floating card')}</h3>
 <p>${tr('تظهر البطاقة بلا صوت والشاشة مفتوحة، وتختفي بعد ١٥ ثانية.', 'The card appears silently while the screen is unlocked and hides after 15 seconds.')}</p>
 ${checkbox('overlay',tr('إظهار الذكر فوق التطبيقات','Show adhkar over other apps'),s.overlay&&s.overlayPermission,!s.overlaySupported||!s.overlayPermission)}
 <div class="mar-tools mar-quick">${button('tryCard',tr('جرّب البطاقة الآن','Try the card now'))}${button('picker',tr('اختيار الأذكار','Choose adhkar'))}</div>
 <p class="mar-try-status" data-mar-try-status aria-live="polite" role="status"></p>
 <p data-mar-power-status hidden></p>
 <p data-mar-count></p>
 <div data-mar-overlay-prompt ${!s.overlaySupported||s.overlayPermission?'hidden':''}>
 <p>${tr('يمكن أن تظهر البطاقة فوق تطبيق آخر. لا تقرأ البطاقة محتوى التطبيقات.', 'The card can appear over another app. It does not read the other app.')}</p>
 ${button('overlaySettings',tr('فتح إعداد إذن الظهور فوق التطبيقات','Open display-over-apps permission'))}</div>
 ${!s.overlaySupported?`<p>${tr('العرض فوق التطبيقات يتطلّب أندرويد ١١ أو أحدث.','Display over apps requires Android 11 or later.')}</p>`:''}
 ${voiced()}

 <section data-mar-auto aria-labelledby="mar-auto-title">
 <h3 id="mar-auto-title">${tr('الظهور التلقائي','Automatic floating card')}</h3>
 ${checkbox('overlayAutomatic',tr('إظهار البطاقة دوريًّا حتى عند إغلاق مصحفي','Show the card on a schedule when Mushafi is closed'),!!s.overlayAutomatic)}
 <div data-mar-auto-fields ${s.overlayAutomatic?'':'hidden'}>
 <label class="mar-row"><span>${tr('التكرار','Repeat every')}</span><select name="overlayPeriod">${options([[30,'٣٠ دقيقة','30 minutes'],[60,'ساعة','1 hour'],[90,'ساعة ونصف','90 minutes'],[120,'ساعتان','2 hours']],s.overlayPeriod??60)}</select></label>
 ${time('overlayStart',tr('من الساعة','From'),s.overlayStart??480)}
 ${time('overlayEnd',tr('إلى الساعة','Until'),s.overlayEnd??1320)}
 </div>
 </section>

 <h3>${tr('أذكار الصباح والمساء','Morning and evening adhkar')}</h3>
 <div class="mar-schedule"><div>${checkbox('morning',tr('تذكير الصباح','Morning reminder'),s.morning)}${time('morningAt',tr('وقت الصباح','Morning time'),s.morningAt)}</div>
 <div>${checkbox('evening',tr('تذكير المساء','Evening reminder'),s.evening)}${time('eveningAt',tr('وقت المساء','Evening time'),s.eveningAt)}</div></div>
 <details class="mar-extra"><summary>${tr('خيارات إضافية','More options')}</summary>
 <label class="mar-row"><span>${tr('حجم الخط','Font size')}</span><input name="font" type="range" min="14" max="24" value="${s.font}"></label>
 <label class="mar-row"><span>${tr('نوع الخط','Font style')}</span><select name="family">${options([['sans','واضح','Standard'],['serif','تقليدي','Serif']],s.family)}</select></label>
 <label class="mar-row"><span>${tr('لون الخط','Text colour')}</span><select name="ink">${options([['green','أخضر داكن','Dark green'],['black','أسود','Black'],['navy','كحلي','Navy']],s.ink)}</select></label>
 ${checkbox('vibrate',tr('الاهتزاز مع إشعار الأذكار','Vibrate for adhkar notifications'),s.vibrate)}
 <div class="mar-tools">${button('notificationSettings',s.notificationPermission?tr('إعدادات الإشعارات','Notification settings'):tr('السماح بالإشعارات','Allow notifications'))}</div>
 </details>
 <details class="mar-extra" data-mar-salawat><summary>${tr('تذكير الصلاة على النبي ﷺ','Salawat reminder')}</summary>
 ${checkbox('salawat',tr('التذكير بالصلاة على النبي','Salawat reminder'),s.salawat)}
 <label class="mar-row mar-voice"><span>${tr('صوت التنبيه','Reminder sound')}</span><select name="sound">${options(sounds,s.sound)}</select></label>
 <div class="mar-tools">${button('preview',tr('استمع إلى الصوت','Preview sound'))}${button('stopPreview',tr('أوقف المعاينة','Stop preview'))}</div>
 <label class="mar-row"><span>${tr('كل','Every')}</span><select name="period">${options([[30,'٣٠ دقيقة','30 minutes'],[60,'ساعة','1 hour'],[90,'ساعة ونصف','90 minutes'],[120,'ساعتان','2 hours']],s.period)}</select></label>
 ${time('start',tr('من الساعة','From'),s.start)}${time('end',tr('إلى الساعة','Until'),s.end)}
 ${s.salawat?button('pause',s.pausedUntil>Date.now()?tr('استئناف التذكير','Resume reminders'):tr('إيقاف لساعتين','Pause for two hours')):''}
 </details>
 <p>${tr('قد تتأخر الإشعارات حسب إعدادات الهاتف. يتبع صوت الإشعارات إعدادات أندرويد.', 'Notifications may be delayed by phone settings. Notification sounds follow Android settings.')}</p>
 <div class="mar-tools mar-save">
 <button class="mar-primary" type="submit">${tr('حفظ الإعدادات','Save settings')}</button></div></form>
 <div class="mar-status" role="status" aria-live="polite"></div>
 <dialog class="mar-dialog" aria-labelledby="mar-picker-title"><form method="dialog"><h3 id="mar-picker-title">${tr('اختيار الأذكار','Choose adhkar')}</h3>
 <p>${tr('اختر ذكرًا أو أكثر. تظهر اختياراتك فقط.', 'Choose one or more. Only your selections can appear.')}</p>
 ${[[tr('التسبيح والتحميد','Glorification and praise'),0,1,4,8],[tr('التهليل والتكبير','Tahlil and takbir'),5,6],[tr('الحوقلة','Hawqala'),7],[tr('الاستغفار والدعاء','Forgiveness and supplication'),2,3,9]].map(([title,...items])=>`<fieldset class="mar-picker-group"><legend>${title}</legend>${items.map(i=>`<label class="mar-check mar-phrase"><input type="checkbox" name="selected" value="${i}" ${initial.includes(i)?'checked':''}><span lang="ar" dir="rtl">${phr[i]}</span></label>`).join('')}</fieldset>`).join('')}
 <div class="mar-tools"><button type="button" data-mar="savePicker" class="mar-primary">${tr('تم','Done')}</button><button type="submit">${tr('إلغاء','Cancel')}</button></div></form></dialog>`;
 const form=content.querySelector('.mar-main'),dlg=content.querySelector('dialog'),status=content.querySelector('.mar-status'),tryStatus=content.querySelector('[data-mar-try-status]');
 const notice=text=>{status.textContent=text;};
 const count=()=>{content.querySelector('[data-mar-count]').textContent=draft.length?tr('الأذكار المختارة: ','Selected: ')+draft.length:tr('لم تختر ذكرًا بعد.','No adhkar selected yet.');};
 count();updateOverlayPermission(form,s);
 form.elements.overlayAutomatic.addEventListener('change',()=>{form.querySelector('[data-mar-auto-fields]').hidden=!form.elements.overlayAutomatic.checked;});
 form.addEventListener('submit',async e=>{e.preventDefault();const f=form.elements;
   const data={selected:[...draft],overlay:f.overlay.checked,morning:f.morning.checked,evening:f.evening.checked,salawat:f.salawat.checked,vibrate:f.vibrate.checked,morningAt:minute(f.morningAt.value),eveningAt:minute(f.eveningAt.value),start:minute(f.start.value),end:minute(f.end.value),period:Number(f.period.value),font:Number(f.font.value),ink:f.ink.value,family:f.family.value,sound:f.sound.value};
   Object.assign(data,{overlayAutomatic:f.overlayAutomatic.checked,overlayPeriod:Number(f.overlayPeriod.value),overlayStart:minute(f.overlayStart.value),overlayEnd:minute(f.overlayEnd.value)});
   if(data.overlayAutomatic&&data.overlay&&data.salawat&&Number.isFinite(data.overlayStart)&&Number.isFinite(data.overlayPeriod)&&Number.isFinite(data.start)&&Number.isFinite(data.period)){
    const cardSlot=m=>{const d=(m-data.overlayStart)%data.overlayPeriod;return (d+data.overlayPeriod)%data.overlayPeriod===0;};
    const span=Math.max(1,Math.min(data.end>data.start?data.end-data.start:1440,1440));
    let moved=null;
    const candidates=data.overlayPeriod===data.period?[Math.floor(data.overlayPeriod/2)]:[...Array(Math.max(2,data.overlayPeriod))].map((_,i)=>i+1);
    for(const off of candidates){const cand=(data.start+off)%1440;let ok=true;for(let m=cand;m<cand+span;m+=data.period){if(cardSlot(m%1440)){ok=false;break;}}if(ok){moved=cand;break;}}
    if(moved!==null&&moved!==data.start)data.start=moved;
   }

   if(data.overlayAutomatic&&(!data.overlay||!draft.length)){notice(tr('فعّل الظهور فوق التطبيقات واختر ذكرًا واحدًا على الأقل.','Allow display over other apps and choose at least one phrase.'));return;}
   if(data.overlayStart===data.overlayEnd){notice(tr('اختر وقتين مختلفين لبداية الظهور التلقائي ونهايته.','Choose different start and end times for the automatic card.'));return;}
   if(data.salawat&&data.start===data.end){notice(tr('اختر وقتين مختلفين للبداية والنهاية.','Choose different start and end times.'));return;}
   try{const state=await plugin().saveUnified(data);const oldPause=s.salawat!==state.salawat;const salawatOpen=content.querySelector('[data-mar-salawat]').open;Object.assign(s,state);if(oldPause){paint(panel,s);panel.querySelector('[data-mar-salawat]').open=salawatOpen;}panel.querySelector('.mar-status').textContent=tr('تم حفظ الإعدادات.','Settings saved.');}
   catch{notice(tr('تعذّر الحفظ. تحقّق من إذن العرض والإعدادات وحاول مجددًا.','Could not save. Check display permission and settings, then try again.'));}
 });
 content.onclick=async e=>{const b=e.target.closest('[data-mar]');if(!b)return;const action=b.dataset.mar;
  try{
    if(action==='picker'){Array.from(dlg.querySelectorAll('input')).forEach(x=>{x.checked=draft.includes(Number(x.value));});dlg.showModal();return;}
    if(action==='savePicker'){
      draft=Array.from(dlg.querySelectorAll('input:checked')).map(x=>Number(x.value)).sort((a,b)=>a-b);
      dlg.close();count();tryStatus.textContent='';return;
    }
    if(action==='tryCard'){
      if(!draft.length){tryStatus.textContent=tr('اختر ذكرًا أولًا لتجربة البطاقة.','Choose an adhkar phrase first.');content.querySelector('[data-mar=picker]').focus();return;}
      if(b.disabled)return;
      b.disabled=true;tryStatus.textContent=tr('جارٍ اختبار البطاقة…','Testing the card…');
      try{
        const state=await plugin().getState();updateOverlayPermission(form,state);
        if(!state.overlaySupported){tryStatus.textContent=overlayTestMessage('unsupported');return;}
        const f=form.elements,result=await plugin().testOverlay({id:draft[0],font:Number(f.font.value),family:f.family.value,ink:f.ink.value});
        if(result.reason==='permission')updateOverlayPermission(form,{...state,overlayPermission:false});
        tryStatus.textContent=overlayTestMessage(result.drawn?'drawn':result.reason);
      }catch{tryStatus.textContent=overlayTestMessage('unavailable');}
      finally{b.disabled=false;}
      return;
    }
    if(action==='preview'){await plugin().preview({sound:form.elements.sound.value});previewActive=true;return;}
    if(action==='stopPreview'){await stopSample();return;}
    if(action==='pause'){const result=await plugin().pauseSalawat({paused:!(s.pausedUntil>Date.now())});s.pausedUntil=result.pausedUntil;b.textContent=s.pausedUntil>Date.now()?tr('استئناف التذكير','Resume reminders'):tr('إيقاف لساعتين','Pause for two hours');return;}
    if(action==='overlaySettings'||action==='notificationSettings'){
      await plugin()[action]();const result=await plugin().getState();
      if(!form.isConnected)return;updateOverlayPermission(form,result);
      if(action==='notificationSettings')b.textContent=result.notificationPermission?tr('إعدادات الإشعارات','Notification settings'):tr('السماح بالإشعارات','Allow notifications');
    }
  }catch{notice(tr('تعذّر تطبيق هذا الخيار.','Could not apply this option.'));}
 };
}
function painted(){const p=document.getElementById(id);if(!p){stopSample().catch(()=>{});return;}if(p.dataset.marBound)return;p.dataset.marBound='1';p.addEventListener('toggle',()=>{if(p.open&&!p.querySelector('form'))void load(p);else if(!p.open)stopSample().catch(()=>{});});if(p.open)void load(p);}
function syncPermissions(){const p=document.getElementById(id);if(!p?.open)return;const f=p.querySelector('form');if(!f)return;plugin()?.getState().then(s=>{if(!f.isConnected)return;updateOverlayPermission(f,s);const b=f.querySelector('[data-mar=notificationSettings]');b.textContent=s.notificationPermission?tr('إعدادات الإشعارات','Notification settings'):tr('السماح بالإشعارات','Allow notifications');}).catch(()=>{});}
document.addEventListener('visibilitychange',()=>{if(!document.hidden)syncPermissions();});window.addEventListener('focus',syncPermissions);
window.MushafiAdhkarUI={markup,painted};
})();
