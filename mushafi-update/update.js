(() => {
'use strict';
const plugin=()=>window.Capacitor?.isNativePlatform?.()&&window.Capacitor?.isPluginAvailable?.('MushafiUpdater')?window.Capacitor.Plugins.MushafiUpdater:null;
const arabic=()=>document.documentElement.lang!=='en';
const t=(ar,en)=>arabic()?ar:en;
const fmt=n=>Number(n).toLocaleString(arabic()?'ar-EG':'en-US',{maximumFractionDigits:1});
const mb=n=>`${fmt(n/1e6)} ${t('ميجابايت','MB')}`;
let pending=null,phase='offer',lastCheck=0,checking=false,recheckRequested=false,polling=false,busy=false,run=0,offeredCode=0,opener=null;
const node=(tag,text='',klass='')=>{const e=document.createElement(tag);e.textContent=text;if(klass)e.className=klass;return e;};
const label=()=>t('تحديث مصحفي الشامل','Mushafi update');
function dialog(){let d=document.querySelector('#mush-update-sheet');if(d)return d;
 d=node('dialog');d.id='mush-update-sheet';d.setAttribute('aria-labelledby','mush-update-heading');
 d.addEventListener('cancel',e=>{e.preventDefault();busy?hide():later();});
 d.addEventListener('close',()=>{if(opener?.isConnected)opener.focus({preventScroll:true});opener=null;});
 document.body.append(d);return d;}
function button(text,fn,primary=false){const b=node('button',text,primary?'mush-update-primary':'');b.type='button';b.addEventListener('click',fn);return b;}
const hide=()=>dialog().close();
function later(){const hideUntil=Date.now()+24*3600*1000;if(pending)try{localStorage.setItem('mush-update-snooze-v1',JSON.stringify({code:pending.versionCode,until:hideUntil}));}catch(_){}hide();}
function show(){if(!pending||document.hidden)return false;const d=dialog();if(!d.open){if(document.querySelector('dialog[open]'))return false;opener=document.activeElement;d.showModal();}return true;}
function offer(force=false){
 if(!pending||(!force&&!['launcher','prefs'].includes(document.body.dataset.mglassView)))return;
 if(!force)try{const s=JSON.parse(localStorage.getItem('mush-update-snooze-v1')||'null');if(s?.code===pending.versionCode&&Number(s.until)>Date.now())return;}catch(_){}
 if(!force&&offeredCode===pending.versionCode)return;
 if(!show())return;offeredCode=pending.versionCode;render();
}
function actionList(...items){const e=node('div','','mush-update-actions');e.append(...items);return e;}
function render(){
 const d=dialog();if(!d.open||!pending)return;
 const shell=node('div','','mush-update-shell');const title=node('h2',phase==='offer'?t('تحديث جديد متاح','Update available'):label());title.id='mush-update-heading';
 shell.append(node('p','مصحفي الشامل','mush-update-kicker'),title);
 const detail=node('p',`${t('الإصدار','Version')} ${pending.versionName} · ${mb(pending.size)}`,'mush-update-detail');shell.append(detail);
 if(phase==='offer'){
  if(pending.notes)shell.append(node('p',pending.notes,'mush-update-notes'));
  shell.append(node('p',t('سيُثبَّت التحديث بدلًا من النسخة الحالية، وستبقى قراءاتك وتنزيلاتك على جهازك.','Installs over the current app. Your reading position and downloads stay on your device.')));
  shell.append(actionList(button(t('تنزيل التحديث','Download update'),()=>void download(),true),button(t('لاحقًا','Later'),later)));
 }else if(phase==='downloading'){
  const bar=node('progress');bar.max=100;bar.id='mush-update-progress';bar.setAttribute('aria-label',t('تقدّم تنزيل التحديث','Update download progress'));bar.value=0;
  const msg=node('p',t('جارٍ بدء التنزيل…','Starting the download…'));msg.id='mush-update-status';msg.setAttribute('role','status');shell.append(bar,msg);
  shell.append(actionList(button(t('إلغاء التنزيل','Cancel download'),e=>void cancel(e.currentTarget)),button(t('إخفاء','Hide'),hide)));
 }else if(phase==='ready'||phase==='source_permission'||phase==='confirm'){
  const msg=phase==='source_permission'?t('اسمح بالتثبيت من مصحفي الشامل في إعدادات أندرويد، ثم ارجع واضغط «تثبيت التحديث».','Allow installs from Mushafi in Android Settings, then return and tap Install update.'):
    phase==='confirm'?t('تابع في شاشة تثبيت أندرويد. لن يتغيّر التطبيق ما لم تؤكّد التثبيت.','Continue in Android’s installer. Nothing changes unless you confirm installation.'):
    t('تم التحقق من ملف التحديث. سيطلب أندرويد تأكيد التثبيت.','The update was verified. Android will ask you to confirm installation.');
  shell.append(node('p',msg));shell.append(actionList(button(phase==='source_permission'?t('فتح إعدادات أندرويد','Open Android settings'):t('تثبيت التحديث','Install update'),()=>void install(),true),button(t('لاحقًا','Later'),later)));
 }else if(phase==='error'){
  shell.append(node('p',t('تعذّر تنزيل التحديث أو التحقق منه. نسختك الحالية لم تتغيّر.','Could not download or verify the update. Your current app is unchanged.')));
  shell.append(actionList(button(t('إعادة المحاولة','Try again'),()=>void download(),true),button(t('إغلاق','Close'),hide)));
 }
 d.replaceChildren(shell);
}
function valid(c){return c&&Number.isSafeInteger(c.versionCode)&&c.versionCode>0&&typeof c.versionName==='string'&&/^[0-9]{1,4}\.[0-9]{1,6}(?:\.[0-9]{1,6})?(?:-release)?$/.test(c.versionName)&&Number.isSafeInteger(c.size)&&c.size>0&&c.size<=100000000;}
async function check(manual=false){
 const p=plugin();if(!p||checking||busy||document.hidden)return;
 if(!manual&&Date.now()-lastCheck<30*60*1000)return;
 checking=true;lastCheck=Date.now();
 try{const c=await p.check();if(c?.available&&valid(c)){const was=pending?.versionCode;pending={versionCode:c.versionCode,versionName:c.versionName.replace(/-release$/,''),size:c.size,notes:typeof c.notes==='string'?c.notes.slice(0,280):''};if(was!==pending.versionCode){phase='offer';offeredCode=0;}offer(manual);if(manual)document.dispatchEvent(new CustomEvent('mushafi:update-check-result',{detail:'available'}));}else if(manual){pending=null;if(dialog().open)hide();document.dispatchEvent(new CustomEvent('mushafi:update-check-result',{detail:'current'}));}}
 catch(_){if(manual)document.dispatchEvent(new CustomEvent('mushafi:update-check-result',{detail:'failed'}));}
 finally{checking=false;if(recheckRequested){recheckRequested=false;lastCheck=0;setTimeout(()=>void check(),250);}}
}
async function download(){
 const p=plugin();if(!p||!pending||busy)return;busy=true;const n=++run;phase='downloading';render();
 const tick=async()=>{if(polling||n!==run||!busy)return;polling=true;try{const s=await p.status();if(n!==run||!busy)return;
 const bytes=Math.max(0,Math.min(pending.size,Number(s?.receivedBytes)||0)), pct=Math.floor(bytes*100/pending.size);
 const track=document.querySelector('#mush-update-progress'),msg=document.querySelector('#mush-update-status');if(track)track.value=pct;
 if(msg){const copy=pct>=100?t('جارٍ التحقق من التحديث…','Verifying the update…'):`${fmt(pct)}${t('٪','%')} · ${mb(bytes)} ${t('من','of')} ${mb(pending.size)}`;if(msg.textContent!==copy)msg.textContent=copy;}
 }catch(_){}finally{polling=false;}};
 const poll=setInterval(()=>void tick(),1000);
 try{const v=await p.download();phase=v?.ready?'ready':'error';}catch(e){phase=e?.message==='UPDATE_CANCELLED'?'offer':'error';}
 finally{clearInterval(poll);++run;busy=false;render();}
}
async function cancel(b){const p=plugin();if(!p||!busy)return;b.disabled=true;try{await p.cancel();}catch(_){b.disabled=false;}}
async function install(){const p=plugin();if(!p||busy)return;busy=true;try{if(phase==='source_permission'){await p.permissionSettings();phase='ready';return;}const r=await p.install();phase=r?.permission?'source_permission':r?.opened?'confirm':'error';}catch(_){phase='error';}finally{busy=false;render();}}
// Native routing keeps all source IDs and asset URLs outside the WebView. The preview uses a fake native bridge.
window.mshfCheckForUpdate=()=>void check(true);
function shell(){
 const main=document.querySelector('#view');if(!main||document.body.dataset.mglassView!=='prefs'||main.querySelector('#mush-update-settings'))return;
 const card=node('section','','card settings-card');card.id='mush-update-settings';const h=node('h2',label());h.id='mush-update-settings-title';card.setAttribute('aria-labelledby',h.id);
 const line=node('p');line.setAttribute('role','status');const b=button(t('تحقّق من وجود تحديث','Check for updates'),()=>{line.textContent=t('جارٍ التحقق…','Checking…');if(pending&&(phase==='ready'||phase==='confirm'||phase==='downloading')){show();render();line.textContent='';}else void check(true);});
 card.append(h,b,line);main.append(card);
 }
if(plugin()){
 new MutationObserver(()=>{if(!document.hidden){shell();if(pending&&!dialog().open)offer();}}).observe(document.body,{attributes:true,attributeFilter:['data-mglass-view'],childList:true,subtree:true});
 document.addEventListener('mushafi:update-check-result',e=>{const line=document.querySelector('#mush-update-settings [role=status]');if(line)line.textContent=e.detail==='current'?t('أنت على أحدث نسخة.','You’re on the latest version.'):e.detail==='available'?'':t('تعذّر التحقق. حاول مجددًا.','Could not check. Try again.');});
}
window.addEventListener('online',()=>{if(checking){recheckRequested=true;return;}lastCheck=0;void check();});
document.addEventListener('visibilitychange',()=>{if(!document.hidden)void check();});
window.addEventListener('load',()=>void check(),{once:true});
})();
