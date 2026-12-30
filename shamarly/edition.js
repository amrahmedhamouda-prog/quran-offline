/* Edition picker for Madinah and the exact optional second Al-Shamrli PDF. */
(() => {
const txt=(ar,en)=>document.documentElement.lang==='en'?en:ar;
const nums=n=>txt(n.toLocaleString('ar-EG'),String(n));
const book='<svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M4 5c3-1 5 0 8 2 3-2 5-3 8-2v13c-3-1-5 0-8 2-3-2-5-3-8-2zM12 7v13"/></svg>';
const link=(href,label)=>`<a href="${href}" target="_blank" rel="noopener noreferrer">${label}</a>`;
const item=(id,name,note,kind,op='')=>`<li data-edition="${id}"><span class="ed-glyph" aria-hidden="true">${book}</span><div class="ed-lines"><strong>${name}</strong><small>${note}</small>${op}</div>${kind}</li>`;
const button=(label,action)=>`<button class="sh-switch" type="button" onclick="${action}">${label}</button>`;
const title=(name,sub,callback='mshfCloseEdition()',label=txt('إغلاق','Close'))=>`<div class="ed-top"><div><h2 id="ed-dialog-title">${name}</h2><p>${sub}</p></div><button class="ed-close" type="button" onclick="${callback}" data-ed-focus>${label}</button></div>`;
let serial=0, opener=null;
function ensure(){
 let d=document.getElementById('edition-study');if(d)return d;
 d=document.createElement('dialog');d.id='edition-study';d.setAttribute('aria-labelledby','ed-dialog-title');document.body.append(d);
 d.addEventListener('cancel',e=>{e.preventDefault();back();});
 d.addEventListener('close',()=>{++serial;if(opener?.isConnected)opener.focus({preventScroll:true});opener=null;});return d;
}
function modal(d,markup,type=''){
 d.onkeydown=null;d.className=type;d.innerHTML=markup;
 if(!d.open){opener=document.activeElement;d.showModal();}
 d.scrollTop=0;d.querySelector('[data-ed-focus]')?.focus({preventScroll:true});
}
function close(){document.getElementById('edition-study')?.close();}
function back(){
 const d=document.getElementById('edition-study');if(!d?.open)return false;
 if(d.classList.contains('sh-pdf-dialog'))choose();else close();
 return true;
}
// Browser history can still be triggered outside the native Back bridge. Do not
// leave an edition sheet floating above the next route in that case.
window.addEventListener('popstate',close);
function choose(){
 const token=++serial,d=ensure();
 modal(d,`${title(txt('طبعات المصحف','Mushaf editions'),txt('صفحات مصوّرة · رواية حفص عن عاصم','Scanned pages · Hafs from Asim'))}<ul class="ed-list">${item('madina',txt('مصحف المدينة','Madinah Mushaf'),txt('الطبعة الافتراضية','Default edition'),`<span class="ed-chip ed-active">${txt('محدّدة','Selected')}</span>`)}</ul><h3 class="ed-group">${txt('الطبعة المصرية','Egyptian edition')}</h3><ul class="ed-list">${shPdfRow()}</ul><p class="ed-note">${txt('يُحفظ موضع القراءة لكل طبعة على حدة.','Each edition remembers its own reading position.')}</p>`);void shPdfRefresh(token);
}
function shPages(n,action,min,extra=''){
 return `<div class="ed-page-controls"><button type="button" ${n<=min?'disabled':''} onclick="${action(n-1)}">${txt('السابق','Previous')}</button><bdi>${nums(n)} / ${nums(522)}</bdi><button type="button" ${n>=522?'disabled':''} onclick="${action(n+1)}">${txt('التالي','Next')}</button>${extra}</div>`;
}
function shSwipe(el,onTurn){
 let start;el.addEventListener('pointerdown',e=>{if(e.isPrimary&&e.pointerType!=='mouse')start=[e.pointerId,e.clientX,e.clientY];});
 el.addEventListener('pointercancel',()=>{start=null;});
 el.addEventListener('pointerup',e=>{if(!start||e.pointerId!==start[0])return;const x=e.clientX-start[1],y=e.clientY-start[2];start=null;if(Math.abs(x)>48&&Math.abs(x)>Math.abs(y)*1.4)onTurn(x>0?1:-1);});
}
function shAttachPanTurn(el,onTurn){
 let start;el.addEventListener('pointerdown',e=>{if(e.isPrimary&&e.pointerType!=='mouse')start=[e.pointerId,e.clientX,e.clientY,el.scrollLeft,Math.max(0,el.scrollWidth-el.clientWidth)];});
 el.addEventListener('pointercancel',()=>{start=null;});
 el.addEventListener('pointerup',e=>{if(!start||e.pointerId!==start[0])return;const dx=e.clientX-start[1],dy=e.clientY-start[2],left=start[3],max=start[4];start=null;
  if(Math.abs(dx)<55||Math.abs(dx)<Math.abs(dy)*1.5)return;
  if(dx>0&&left<2||dx<0&&left>=max-2)onTurn(dx>0?1:-1);
 });
}
window.mshfEditionPrefs=()=>`<section class="card settings-card ed-prefs" aria-labelledby="ed-prefs-title"><div class="ed-heading"><span class="ed-intro-mark">${book}</span><div><h2 id="ed-prefs-title">${txt('طبعات المصحف','Mushaf editions')}</h2><p>${txt('مصحف المدينة','Madinah Mushaf')}</p></div></div><button class="ed-current" type="button" onclick="mshfChooseEdition()">${txt('عرض الطبعات','View editions')}</button></section>`;
window.mshfEditionSources=()=>`<details class="credits sh-source" id="credits-shamarly"><summary>${txt('مصادر طبعات المصحف','Mushaf edition sources')}</summary><h3>${shPdfName()}</h3><p>${txt('الإصدار الإلكتروني الثاني (١٤٣١ هـ)، بخطّ محمد سعد إبراهيم الحداد.','Second electronic edition (1431 AH), calligraphy by Muhammad Saad Ibrahim Haddad.')} ${link('https://quraat.info/',txt('تيسير القراءات العشر','Taysir al-Qira’at al-Ashr'))}</p><p>${link('https://archive.org/details/mushaf-shamrley',txt('ملف PDF الأصلي وإذن الاستخدام المطبوع على الغلاف','Original PDF and permission statement printed on its cover'))}</p></details>`;
window.mshfOpenTajweedEdition=()=>{close();if(typeof go==='function')go('tajweed');};
window.mshfChooseEdition=choose;
window.mshfCloseEdition=close;
window.mshfEditionBack=back;
const shPdfPageKey='shamarly-pdf-page-v1';let shPdfState=null,shPdfBusy=false,shPdfNote='';
const shPdfPlugin=()=>window.Capacitor?.isNativePlatform?.()&&window.Capacitor?.isPluginAvailable?.('MushafiEditions')?window.Capacitor.Plugins.MushafiEditions:null;
const shPdfName=()=>txt('مصحف الشمرلي','Al-Shamrli Mushaf');
const shPdfSavedPage=()=>Math.max(1,Math.min(522,Math.trunc(Number(store.get(shPdfPageKey,2)))||2));
function shPdfRow(){return item('shamrli-pdf',shPdfName(),txt('الإصدار الإلكتروني الثاني · ملف PDF اختياري · ١٢٩ ميجابايت','Second electronic edition · Optional PDF · 129 MB'),'<span class="sh-pdf-action"></span>','<small class="sh-pdf-status" role="status"></small>');}
function shPdfPaint(){const row=ensure().querySelector('[data-edition=shamrli-pdf]');if(!row)return;
 const act=row.querySelector('.sh-pdf-action'),label=row.querySelector('.sh-pdf-status');label.textContent=shPdfNote||(!shPdfState?.allowed?txt('التنزيل غير متاح بعد.','Download is not available yet.'):(shPdfState?.saved?txt('محفوظ على الجهاز','Saved on device'):''));
 const b=document.createElement('button');b.type='button';b.className='sh-switch';b.textContent=shPdfBusy?txt('إلغاء','Cancel'):shPdfState?.saved?txt('قراءة','Read'):txt('تنزيل','Download');
 b.disabled=shPdfCancelling||(!shPdfState?.allowed&&!shPdfBusy);b.onclick=shPdfBusy?()=>void shPdfCancel(b):shPdfState?.saved?()=>shPdfRead():()=>void shPdfDownload();act.replaceChildren(b);
}
async function shPdfRefresh(turn){shPdfPaint();try{const p=shPdfPlugin();shPdfState=p?await p.status():null;}catch(_){shPdfState=null;}if(turn===serial)shPdfPaint();}
let shPdfCancelling=false,shPdfRun=0;
const shPdfBytes=n=>`${(Math.max(0,n)/1000000).toLocaleString(txt('ar-EG','en-US'),{maximumFractionDigits:1})} ${txt('ميجابايت','MB')}`;
const shPdfError=msg=>{
 const http=typeof msg==='string'&&/^PDF_HTTP_([1-5][0-9]{2})$/.exec(msg);
 if(http)return txt(`مصدر الملف لم يسمح بالتنزيل (HTTP ${http[1]}).`,`The download source returned HTTP ${http[1]}.`);
 const messages={
  'Cancelled':['أُلغي التنزيل.','Download cancelled.'],
  'PDF_DNS':['تعذّر العثور على خادم الملف (DNS). جرّب اتصالًا آخر.','Could not find the download server (DNS). Try another connection.'],
  'PDF_TLS':['تعذّر الاتصال الآمن بخادم الملف (TLS). جرّب اتصالًا آخر.','Could not connect securely to the download server (TLS). Try another connection.'],
  'PDF_TIMEOUT':['انتهت مهلة الاتصال بخادم الملف. يمكنك إعادة المحاولة.','The connection to the download server timed out. Try again.'],
  'PDF_CONNECTION':['انقطع الاتصال بخادم الملف. يمكنك إعادة المحاولة.','The connection to the download server was interrupted. Try again.'],
  'PDF_STORAGE':['لا توجد مساحة كافية. حرّر بعض المساحة وأعد المحاولة.','Not enough space. Free some space and try again.'],
  'PDF_PRIVATE_STORAGE':['تعذّر الوصول إلى مساحة حفظ التطبيق.','The app could not access its storage.'],
  'PDF_VERIFY':['لم يطابق الملف الطبعة المطلوبة، ولم يُحفظ.','The file did not match the required edition and was not saved.']
 };return txt(...(Object.prototype.hasOwnProperty.call(messages,msg)?messages[msg]:['لم يكتمل التنزيل؛ لم يُحفظ ملف ناقص. يمكنك المحاولة مجددًا.','The download did not finish. No incomplete file was saved. Try again.']));
};
function shPdfUpdateLabel(){const label=ensure().querySelector('[data-edition=shamrli-pdf] .sh-pdf-status');if(label&&label.textContent!==shPdfNote)label.textContent=shPdfNote;}
async function shPdfCancel(b){const p=shPdfPlugin();if(!p||!shPdfBusy||shPdfCancelling)return;
 shPdfCancelling=true;b.disabled=true;shPdfNote=txt('جارٍ الإلغاء…','Cancelling…');shPdfUpdateLabel();
 try{await p.cancelPdf();}catch(_){if(shPdfBusy){shPdfCancelling=false;shPdfNote=txt('لم يُرسل طلب الإلغاء. حاول مجددًا.','Could not request cancellation. Try again.');shPdfPaint();}}
}
async function shPdfDownload(){const p=shPdfPlugin();if(!p||!shPdfState?.allowed||shPdfBusy||shPdfState.saved)return;
 const run=++shPdfRun;let interval=null,last=-1,changed=Date.now(),polling=false;
 const set=s=>{shPdfNote=s;shPdfUpdateLabel();};
 shPdfBusy=true;shPdfCancelling=false;shPdfNote=txt('جارٍ التحقق من الاتصال بمصدر الملف…','Checking the download source…');shPdfPaint();
 // A native check, rather than navigator.onLine, diagnoses the exact source and follows the existing mirror order.
 const refresh=async()=>{
  if(polling||shPdfCancelling||run!==shPdfRun)return;polling=true;
  try{
   const s=await p.status();if(run!==shPdfRun||shPdfCancelling||s?.saved)return;
   const total=Number(s?.bytes)||128684026;const n=Math.min(total,Math.max(0,Number(s?.receivedBytes)||0));
   if(n!==last){last=n;changed=Date.now();}
   if(n>=total){set(txt('اكتمل نقل الملف. جارٍ التحقق من الطبعة…','File transfer complete. Verifying the edition…'));return;}
   const waiting=Date.now()-changed>=15000;
   if(n===0){if(waiting)set(txt('لم يبدأ نقل الملف بعد. جارٍ انتظار استجابة المصدر…','No data received yet. Waiting for the source…'));return;}
   const size=txt(`${shPdfBytes(n)} من ${shPdfBytes(total)}`,`${shPdfBytes(n)} of ${shPdfBytes(total)}`);
   const pct=txt(`${nums(Math.floor(100*n/total))}٪`,`${Math.floor(100*n/total)}%`);
   set(waiting?txt(`في انتظار بيانات جديدة · ${pct} · ${size}`,`Waiting for data · ${pct} · ${size}`):txt(`جارٍ التنزيل · ${pct} · ${size}`,`Downloading · ${pct} · ${size}`));
  }catch(_){}finally{polling=false;}
 };
 try{
  const download=p.downloadPdf();interval=setInterval(()=>void refresh(),1000);void refresh();
  const saved=await download;if(!saved?.saved)throw Error('PDF_INCOMPLETE');shPdfState=saved;shPdfNote='';
 }catch(e){shPdfNote=shPdfError(typeof e?.message==='string'?e.message:e?.code);}
 finally{if(interval!==null)clearInterval(interval);++shPdfRun;shPdfBusy=false;shPdfCancelling=false;shPdfPaint();}
}
async function shPdfRead(n=shPdfSavedPage(),detail=false){
 const p=shPdfPlugin();if(!p||!shPdfState?.allowed||!shPdfState.saved||!Number.isInteger(n)||n<1||n>522)return;
 const d=ensure(),turn=++serial;resetAutoScroll();
 modal(d,`<div class="sh-shell sh-pdf-shell">${title(shPdfName(),txt('الإصدار الإلكتروني الثاني · PDF','Second electronic edition · PDF'),'mshfChooseEdition()',txt('العودة إلى الطبعات','Back to editions'))}<div class="sh-actions">${button(detail?txt('ملاءمة الصفحة','Fit page'):txt('تكبير','Zoom'),`mshfShamPdfRead(${n},${!detail})`)}${shPages(n,q=>`mshfShamPdfRead(${q},${detail})`,1,button(txt('الغلاف الأصلي','Original cover'),'mshfShamPdfRead(1)')+`<form class="sh-jump" onsubmit="mshfShamPdfRead(this.querySelector('input').valueAsNumber,${detail});return false"><input type="number" inputmode="numeric" min="1" max="522" value="${n}" required aria-label="${txt('رقم الصفحة','Page number')}"><button>${txt('انتقال','Go')}</button></form>`)}</div><div class="sh-pdf-page ${detail?'sh-pdf-detail':''}" tabindex="0" aria-label="${txt('صفحة مصوّرة من المصحف','Scanned Mushaf page')}"><p class="sh-pdf-load" role="status">${txt('جارٍ فتح الصفحة…','Opening page…')}</p></div></div>`,'sh-dialog sh-pdf-dialog');
 const pane=d.querySelector('.sh-pdf-page');detail?shAttachPanTurn(pane,k=>shPdfRead(n+k,true)):shSwipe(pane,k=>shPdfRead(n+k,false));
 d.onkeydown=e=>{if(e.target.tagName==='INPUT'||e.key!=='ArrowLeft'&&e.key!=='ArrowRight')return;e.preventDefault();const k=e.key==='ArrowRight'?1:-1;if(detail&&e.target===pane){pane.scrollBy({left:k*60});return;}shPdfRead(n+k,detail);};
 const error=()=>{const line=pane.querySelector('.sh-pdf-load');if(line)line.textContent=txt('تعذّر فتح هذه الصفحة. حاول مجددًا.','This page could not be opened. Try again.');};
 try{const r=await p.renderPdfPage({page:n,detail});if(turn!==serial||!d.open)return;
 if(typeof r?.file!=='string'||!/^file:\/\/[^?#]+\/mushafi-shamrli-pdf-v1\/page-[1-9][0-9]*-(fit|detail)\.png$/.test(r.file)||r.page!==n||!window.Capacitor?.convertFileSrc)throw Error();
 const img=document.createElement('img');img.alt=txt('صورة الصفحة ','Scanned page ')+nums(n);img.dataset.shPdfPage=String(n);img.draggable=false;
 img.onload=()=>{if(turn!==serial||!d.open)return;pane.querySelector('.sh-pdf-load')?.remove();pane.append(img);if(n!==1)store.set(shPdfPageKey,n);};img.onerror=error;img.src=window.Capacitor.convertFileSrc(r.file);
 }catch(_){if(turn===serial&&d.open)error();}
}
window.mshfShamPdfRead=shPdfRead;

})();
