const MushafiToolsUI=(()=>{
 const t=(ar,en)=>mlaunchT(ar,en), en=()=>mshfUI.language()==='en';
 const safe=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
 const native=()=>window.Capacitor?.isNativePlatform?.()&&window.Capacitor?.Plugins?.MushafiTools;
 const durations=[15,30,60], maxMinutes=1440;
 let choice=null, custom='', durationTouched=false;
 const customNumber=value=>{
  if(!/^(?:[0-9]{1,4}|[٠-٩]{1,4}|[۰-۹]{1,4})$(?![\s\S])/.test(value))return null;
  const digits=value.replace(/[٠-٩۰-۹]/g,d=>String(d.charCodeAt(0)&15));
  const n=Number(digits);return n>=1&&n<=maxMinutes?n:null;
 };
 const pickedMinutes=()=>choice==='custom'?customNumber(custom):durations.includes(choice)?choice:null;
 let deadline=0,timer=0,revision=-1,notice='',sleepBusy=false,
   fired=false,initialized=false,readBusy=false;
 function remaining(){return deadline?Math.max(0,Math.ceil((deadline-performance.now())/1000)):0;}
 function clock(seconds){const h=Math.floor(seconds/3600),m=Math.floor(seconds/60)%60,pad=x=>String(x).padStart(2,'0');const text=(h?`${h}:`:'')+pad(m)+':'+pad(seconds%60);return en()?text:text.replace(/[0-9]/g,n=>'٠١٢٣٤٥٦٧٨٩'[+n]);}
 function stopLocal(){
  // The Android service stops separately, even when this screen is suspended.
  // Invalidate a still-loading play request and stop only the app's Quran players.
  ++playIntent;
  if(playing&&(!nativeRecitation||playing.clip||!audio.inNative))closePlayer();
  haramStop();mshfWayStop();memClearMedia();
 }
 function apply(s,initial=false){
  if(!s||!Number.isInteger(s.rev)||s.rev<revision||!Number.isInteger(s.seconds)||s.seconds<0||s.seconds>maxMinutes*60)throw Error('Invalid sleep timer state');
  const newFire=s.elapsed&&s.rev>revision&&!initial;
  revision=s.rev;deadline=s.seconds>0?performance.now()+s.seconds*1000:0;fired=!!s.elapsed;
  if(newFire)stopLocal();paintTime();schedule();
 }
 async function refresh(){
  const n=native();if(!n||readBusy)return;readBusy=true;
  try{const s=await n.sleepStatus();if(s.rev>=revision)apply(s,!initialized);initialized=true;}
  catch(_){if(cur.tab==='timer'){notice=t('تعذّر التحقق من حالة المؤقت.','Could not check the timer.');paintTime();}}
  finally{readBusy=false;}
 }
 function localExpire(){deadline=0;fired=true;stopLocal();paintTime();}
 function tick(){
  if(!deadline)return;
  if(remaining()===0){if(native()){paintTime();void refresh();timer=setTimeout(tick,1000);}else localExpire();return;}
  paintTime();schedule();
 }
 function schedule(){clearTimeout(timer);if(deadline)timer=setTimeout(tick,1000);}
 function automaticAllowed(){
  if(!deadline||remaining()>0)return true;
  if(native())void refresh();else localExpire();
  return false;
 }
 function paintTime(){
  const status=$('#sleep-status'), countdown=$('#sleep-count'), cancel=$('#sleep-cancel'), begin=$('#sleep-start');
  if(!status||!countdown||!cancel||!begin)return;
  countdown.textContent=clock(remaining());countdown.hidden=!deadline;
  const message=notice||(deadline?(remaining()?t('المؤقت يعمل','Timer on'):t('جارٍ إيقاف التلاوة…','Stopping recitation…')):fired?t('انتهى المؤقت.','Timer ended.'):t('المؤقت متوقف.','Timer off.'));
  if(status.textContent!==message)status.textContent=message;
  cancel.hidden=!deadline;cancel.disabled=sleepBusy;begin.disabled=sleepBusy||pickedMinutes()===null;
  const field=$('#sleep-custom-field'), input=$('#sleep-custom-value'), error=$('#sleep-custom-error');
  if(field&&input&&error){field.hidden=choice!=='custom';input.disabled=sleepBusy;const invalid=choice==='custom'&&durationTouched&&pickedMinutes()===null;input.setAttribute('aria-invalid',String(invalid));error.hidden=!invalid;}
  const label=deadline?t('تغيير المؤقت','Replace timer'):t('بدء المؤقت','Start timer');if(begin.textContent!==label)begin.textContent=label;
 }
 const header=(kind,title)=>`<button class="ml-back mglass-back" type="button" data-mtools-back>${mlaunchI('arrow')}${t('رجوع','Back')}</button><header class="tools56-hero">${mhomePic(kind,'svg')}<h1 id="tools56-title" tabindex="-1">${title}</h1></header>`;
 const back=()=>internalBack(()=>go('launcher'));
 function timerView(){return `<section class="tools56" aria-labelledby="tools56-title">${header('sleep',t('مؤقت النوم','Sleep timer'))}<div class="tools56-card">
   <output id="sleep-count" class="tools56-clock" dir="ltr" aria-live="off" hidden></output><p id="sleep-status" role="status" class="tools56-note"></p>
   <fieldset><legend>${t('بعد كم دقيقة تتوقف التلاوة؟','When should recitation stop?')}</legend><div class="tools56-options tools57-presets">${durations.map(m=>`<label><input type="radio" name="sleep-minutes" value="${m}"${m===choice?' checked':''}><span>${en()?`${m} min`:`${ard(m)} د`}</span></label>`).join('')}</div>
   <div class="tools56-options tools57-custom-choice"><label><input type="radio" name="sleep-minutes" value="custom"${choice==='custom'?' checked':''}><span>${t('مدة مخصصة','Custom duration')}</span></label></div>
   <div id="sleep-custom-field"${choice==='custom'?'':' hidden'}><label for="sleep-custom-value">${t('المدة بالدقائق','Duration in minutes')}</label><input id="sleep-custom-value" type="text" inputmode="numeric" autocomplete="off" enterkeyhint="done" dir="ltr" placeholder="${en()?'45':'٤٥'}" aria-describedby="sleep-custom-error" value="${safe(custom)}"><p id="sleep-custom-error" class="tools57-validation" role="status" hidden>${t('أدخل عددًا صحيحًا من ١ إلى ١٤٤٠ دقيقة.','Enter a whole number from 1 to 1440 minutes.')}</p></div></fieldset>
   <div class="tools56-actions tools57-timer-actions"><button type="button" id="sleep-start" disabled>${t('بدء المؤقت','Start timer')}</button><button type="button" id="sleep-cancel" hidden>${t('إلغاء المؤقت','Cancel timer')}</button></div></div></section>`;}

 async function changeSleep(on){
  const minutes=pickedMinutes(), raw=choice==='custom'?custom:String(minutes);if(sleepBusy||on&&minutes===null)return;sleepBusy=true;notice='';paintTime();
  try{const n=native();if(n){const s=on?await n.sleepStart({minutes:raw}):await n.sleepCancel();apply(s);initialized=true;}
    else{deadline=on?performance.now()+minutes*60000:0;fired=false;schedule();}}
  catch(_){notice=t('تعذّر تغيير المؤقت. حاول مرة أخرى.','Could not change the timer. Try again.');}
  finally{sleepBusy=false;paintTime();}
 }
 let sel={s:1,a:1}, generation=0, picture=null, sharing=false, override=null, wasImagePage=false, sessionLast=null;
 const lastImageShareKey='share-ayah-image-last-confirmed-v1';
 function selection(s,a){return mshfValidAyah(s,a)?{s,a}:null;}
 function lastShared(){const raw=store.get(lastImageShareKey,null);return sessionLast||selection(raw?.s,raw?.a)||{s:1,a:1};}
 function rememberShared(card){const pick=selection(card.s,card.a);if(!pick)return;sessionLast=pick;store.set(lastImageShareKey,pick);}
 function openImage(s,a){override=selection(s,a)||lastShared();invalidate();if(cur.tab==='sharepic')void render();else go('sharepic');}
 function invalidate(){++generation;picture=null;}
 function options(s,a){return DATA.verses[s-1].map((_,i)=>`<option value="${i+1}"${a===i+1?' selected':''}>${en()?i+1:ard(i+1)}</option>`).join('');}
 function imageView(){if(override||!wasImagePage){sel=override||lastShared();override=null;}const {s,a}=sel;return `<section class="tools56" aria-labelledby="tools56-title">${header('share',t('مشاركة الآية كصورة','Share a verse as an image'))}<div class="tools56-card">
  <div class="tools56-fields"><label for="ash-surah">${t('السورة','Surah')}<select id="ash-surah">${DATA.surahs.map((x,i)=>`<option value="${i+1}"${i+1===s?' selected':''}>${safe(x.name)}</option>`).join('')}</select></label><label for="ash-ayah">${t('الآية','Verse')}<select id="ash-ayah">${options(s,a)}</select></label></div>
  <p id="ash-status" class="tools56-note" role="status"></p><img id="ash-preview" class="tools56-picture" hidden><div class="tools56-actions"><button type="button" id="ash-share" disabled>${t('مشاركة الصورة','Share image')}</button><button type="button" id="ash-save" hidden>${t('حفظ الصورة','Save image')}</button><button type="button" id="ash-retry" hidden>${t('إعادة المحاولة','Try again')}</button></div></div></section>`;}
 function wrap(ctx,text,max){
  const lines=[];let line='';for(const word of text.split(/ +/u)){
   if(ctx.measureText(word).width>max)throw Error('Unbreakable verse token');
   const more=line?line+' '+word:word;
   if(line&&ctx.measureText(more).width>max){lines.push(line);line=word;}else line=more;
  }if(line)lines.push(line);if(lines.join(' ')!==text.replace(/ +/g,' '))throw Error('Verse transcription changed');return lines;
 }
 function makeImage(s,a,verse){
  const canvas=document.createElement('canvas'),ctx=canvas.getContext('2d');
  if(!ctx)throw Error('Canvas unavailable');
  const W=1080,MAX=900;let size=76,lines,step;
  for(;size>=43;size-=3){ctx.font=`${size}px AmiriQuran`;lines=wrap(ctx,verse,MAX);step=Math.ceil(size*1.75);if(lines.length*step+430<=4096)break;}
  if(!lines?.length||lines.length*step+430>4096)throw Error('Verse exceeds layout');
  canvas.width=W;canvas.height=Math.max(900,lines.length*step+430);
  const h=canvas.height,grad=ctx.createLinearGradient(0,0,W,h);grad.addColorStop(0,'#dceee4');grad.addColorStop(1,'#f7f4e9');ctx.fillStyle=grad;ctx.fillRect(0,0,W,h);
  ctx.lineWidth=4;ctx.strokeStyle='#8eae9b';ctx.strokeRect(39,39,1002,h-78);ctx.lineWidth=1.5;ctx.strokeRect(51,51,978,h-102);
  for(const [x,y] of [[76,76],[1004,76],[76,h-76],[1004,h-76]]){ctx.fillStyle='#8eae9b';ctx.beginPath();ctx.moveTo(x,y-9);ctx.lineTo(x+9,y);ctx.lineTo(x,y+9);ctx.lineTo(x-9,y);ctx.closePath();ctx.fill();}
  const center=(value,y,font,color,direction='rtl')=>{ctx.direction=direction;ctx.textAlign='center';ctx.textBaseline='alphabetic';ctx.font=font;ctx.fillStyle=color;ctx.fillText(value,540,y);};
  center('مصحفي الشامل',132,'39px QuranNotoSans','#1c604c');
  const lineStart=215+(h-(lines.length*step+430))/2+size;
  lines.forEach((line,i)=>center(line,lineStart+i*step,`${size}px AmiriQuran`,'#163a2e'));
  ctx.strokeStyle='#89a99b';ctx.beginPath();ctx.moveTo(352,h-221);ctx.lineTo(728,h-221);ctx.stroke();
  center(`${surahName(s)} · الآية ${ard(a)}`,h-161,'35px QuranNotoSans','#315648');
  center('© 2007–2021 Tanzil Project  ·  CC BY 3.0  ·  tanzil.net/docs/text_license',h-77,'28px sans-serif','#405e52','ltr');
  return canvas.toDataURL('image/png');
 }
 function toFile(png,s,a){const arr=Uint8Array.from(atob(png.slice('data:image/png;base64,'.length)),x=>x.charCodeAt(0));return new File([arr],`mushafi-${s}-${a}.png`,{type:'image/png'});}
 async function paintImage(){
  const img=$('#ash-preview'), status=$('#ash-status'),share=$('#ash-share'),retry=$('#ash-retry'),save=$('#ash-save');if(!img||!status||!share)return;
  const {s,a}=sel, verse=DATA.verses[s-1][a-1], now=++generation;picture=null;
  const present=()=>now===generation&&img.isConnected&&cur.tab==='sharepic';
  img.hidden=true;share.disabled=true;retry.hidden=true;save.hidden=true;status.textContent=t('جارٍ إعداد الصورة…','Preparing image…');
  try{
   const loaded=await document.fonts.load('76px AmiriQuran',verse);if(!loaded.length)throw Error('Quran font unavailable');
   await document.fonts.load('39px QuranNotoSans','مصحفي الشامل');if(!present())return;
   const data=makeImage(s,a,verse);if(!data.startsWith('data:image/png;base64,')||data.length>4*1024*1024)throw Error('Card size');
   const file=toFile(data,s,a);img.alt=`${surahName(s)} · الآية ${ard(a)}: ${verse}`;img.src=data;await img.decode();if(!present())return;
   picture={data,file,now,s,a};img.hidden=false;status.textContent='';
   const can=!!native()||!!navigator.canShare?.({files:[file]});share.disabled=!can||sharing;save.hidden=!!native()||can;
   if(!can)status.textContent=t('المشاركة المباشرة غير متاحة هنا. يمكنك حفظ الصورة.','Direct sharing is unavailable here. You can save the image.');
  }catch(_){if(present()){status.textContent=t('تعذّر إعداد الصورة.','Could not prepare the image.');retry.hidden=false;}}
 }
 async function sendImage(){
  if(!picture||picture.now!==generation||sharing)return;
  const card=picture,status=$('#ash-status'),button=$('#ash-share');sharing=true;button.disabled=true;
  try{const n=native();if(n){
   // Older Android bridges resolve at launch. Only a user-selected target can update history.
   const result=await n.shareAyahPng({png:card.data.slice('data:image/png;base64,'.length)});
   if(result?.targetChosen===true)rememberShared(card);
  }else{await navigator.share({files:[card.file]});rememberShared(card);}}
  catch(e){if(e?.name!=='AbortError'&&status.isConnected&&card===picture)status.textContent=t('تعذّر فتح قائمة المشاركة. حاول مرة أخرى.','Could not open sharing. Try again.');}
  finally{sharing=false;const newButton=$('#ash-share');if(picture&&newButton&&newButton.isConnected)newButton.disabled=!(native()||navigator.canShare?.({files:[picture.file]}));}
 }
 function start(){
  const n=native();if(n){void Promise.resolve().then(()=>n.addListener('sleepExpired',s=>{if(s.rev>revision){apply(s);initialized=true;}})).catch(()=>{});void refresh();}
  document.addEventListener('visibilitychange',()=>{if(!document.hidden){if(n)void refresh();else tick();}});
  document.addEventListener('input',e=>{if(e.target.id==='sleep-custom-value'){custom=e.target.value;durationTouched=custom!=='';notice='';paintTime();}});
  document.addEventListener('change',e=>{
   const el=e.target;if(el.matches?.('[name=sleep-minutes]')){choice=el.value==='custom'?'custom':+el.value;notice='';paintTime();return;}
   if(el.id==='ash-surah'&&validSurah(+el.value)){sel={s:+el.value,a:1};$('#ash-ayah').innerHTML=options(sel.s,sel.a);invalidate();void paintImage();}
   if(el.id==='ash-ayah'&&selection(sel.s,+el.value)){sel={...sel,a:+el.value};invalidate();void paintImage();}
  });
  document.addEventListener('click',e=>{const b=e.target.closest?.('button');if(!b)return;
   if(b.matches('[data-mtools-back]'))back();
   else if(b.id==='sleep-start')void changeSleep(true);else if(b.id==='sleep-cancel')void changeSleep(false);
   else if(b.id==='ash-share')void sendImage();else if(b.id==='ash-retry')void paintImage();
   else if(b.id==='ash-save'&&picture&&picture.now===generation){const a=document.createElement('a');a.href=picture.data;a.download=picture.file.name;a.click();}
  });
 }
 let lastPage;
 function painted(tab){if((tab==='timer'||tab==='sharepic')&&tab!==lastPage)$('#tools56-title')?.focus({preventScroll:true});lastPage=tab;wasImagePage=tab==='sharepic';if(tab==='timer'){paintTime();void refresh();}else if(tab==='sharepic')void paintImage();else if(picture)invalidate();}
 return {start,timerView,imageView,openImage,painted,automaticAllowed};
})();
