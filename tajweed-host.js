/* Same-origin Tajweed reader route. Does not touch the Madinah renderer or app preferences. */
(()=>{
 'use strict';
 const T_URL='https://tanzil.net/pub/download/index.php?quranType=uthmani&outType=txt-2&marks=true&sajdah=true';
 const SHA='18c719bb3ba26d32ef457f40dad77cd28c4c5a34156833e26a8e5fcfdd246fb1';
 const N=1384015,CACHE='mushafi-tajweed-tanzil-'+SHA;
 const frame=()=>document.querySelector('#tj-app-frame');
 const card=()=>`<button class="ml-tile mglass-tile tj-hub-card" type="button" data-ml-go="tajweed"><span class="tj-hub-icon" aria-hidden="true"><svg viewBox="0 0 24 24"><path d="M4 5h16M4 11h10M4 17h16"/><circle cx="18" cy="11" r="2"/><circle cx="8" cy="17" r="2"/><circle cx="15" cy="5" r="2"/></svg></span><strong>التجويد الملوّن</strong><small>قراءة اختياريّة · رواية حفص عن عاصم</small></button>`;
 const view=()=>{const root=document.documentElement;const d=['night','plum'].includes(root.dataset.theme)||root.dataset.mpaletteMode==='dark';return `<section id="tj-app" class="ml-shell" lang="ar" dir="rtl" aria-label="التجويد الملوّن"><button type="button" class="ml-back mglass-back" data-tj-exit>‹ القرآن الكريم</button><iframe title="قارئ التجويد الملوّن" id="tj-app-frame" referrerpolicy="no-referrer" src="tajweed/index.html?theme=${d?'night':'light'}"></iframe></section>`;};
 const back=()=>{try{return frame()?.contentWindow?.MushafiTajweedChild?.back()===true;}catch{return false;}};
 const credits=()=>`<details class="credits" id="credits-tajweed"><summary>التجويد الملوّن</summary><p>النص بالرسم العثماني، رواية حفص عن عاصم، من ${sourceLink('https://tanzil.net/','مشروع تنزيل (Tanzil)')}، الإصدار ١٫١. يُعرض النص كما هو من المصدر.</p><p><a href="tajweed/licenses/Tanzil-Text-License.txt">إشعار حقوق نص القرآن كاملاً</a> · ${sourceLink('https://github.com/mwiederrecht/ghunna','محرك غُنّة (ghunna 0.2.0)')} · <a href="tajweed/licenses/ghunna-MIT.txt">رخصة MIT</a> · <a href="tajweed/licenses/Amiri-Quran-OFL.txt">رخصة خط أميري قرآن</a></p><p>مراجع الدليل: ${sourceLink('https://ar.wikisource.org/wiki/%D8%AA%D8%AD%D9%81%D8%A9_%D8%A7%D9%84%D8%A3%D8%B7%D9%81%D8%A7%D9%84','تحفة الأطفال')} و${sourceLink('https://ar.wikisource.org/wiki/%D8%A7%D9%84%D8%AC%D8%B2%D8%B1%D9%8A%D8%A9','المقدمة الجزرية')}.</p><button type="button" id="tj-delete">حذف تنزيل التجويد الملوّن</button><p id="tj-delete-result" role="status"></p></details>`;
 async function fetchCorpus(){
   const cap=window.Capacitor;
   if(!frame()||!cap?.isNativePlatform?.()||cap.getPlatform?.()!=='android'||typeof cap.nativePromise!=='function')throw Error('TAJWEED_ANDROID_UNAVAILABLE');
   const response=await cap.nativePromise('CapacitorHttp','request',{url:T_URL,method:'GET',disableRedirects:true,responseType:'arraybuffer',connectTimeout:10000,readTimeout:15000,headers:{Accept:'application/octet-stream'}});
   if(response?.status!==200||response.url!==T_URL||typeof response.data!=='string'||response.data.length>1900000)throw Error('TAJWEED_RESPONSE');
   const encoded=response.data.replace(/[\r\n\t ]+/g,'');
   if(encoded.length!==4*Math.ceil(N/3)||!/^[A-Za-z0-9+/]+={0,2}$/.test(encoded))throw Error('TAJWEED_ENCODING');
   const plain=atob(encoded);if(plain.length!==N)throw Error('TAJWEED_SIZE');
   return new Response(Uint8Array.from(plain,c=>c.charCodeAt(0)),{headers:{'content-type':'text/plain; charset=utf-8'}});
 }
 window.addEventListener('message',event=>{const f=frame();if(!f||event.origin!==location.origin||event.source!==f.contentWindow)return;if(event.data?.type==='mushafi-tajweed-view'){const s=document.getElementById('tj-app');if(s&&typeof event.data.view==='string')s.setAttribute('data-tj-view',event.data.view);return;}if(event.data?.type!=='mushafi-tajweed-height')return;const h=event.data.height;if(Number.isInteger(h)&&h>=100&&h<=24000)f.style.blockSize=h+'px';});
 document.addEventListener('click',async e=>{
   if(e.target.closest('[data-tj-exit]')){internalBack(()=>go('quran'));return;}
   const b=e.target.closest('#tj-delete');if(!b)return;b.disabled=true;
   try{const removed=await caches.delete(CACHE);const n=document.querySelector('#tj-delete-result');if(n)n.textContent=removed?'حُذف تنزيل التجويد الملوّن من هذا الجهاز.':'لا توجد نسخة مُنزّلة على هذا الجهاز.';}
   catch{const n=document.querySelector('#tj-delete-result');if(n)n.textContent='تعذّر حذف التنزيل. أعد المحاولة.';}finally{b.disabled=false;}
 });
 window.MushafiTajweed=Object.freeze({card,view,credits,back,fetchCorpus});
})();
