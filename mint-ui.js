/* Approved Mushafi visual treatment. No app preferences, content or schedule writes. */
'use strict';
window.MushafiMint=(()=>{
const artFiles={house:'home',mushaf:'book',read:'book',bookmark:'book',beads:'beads',tasbih:'beads',compass:'compass',mosque:'home',plan:'khatma',duas:'dua',selected:'book',mat:'prayer',sun:'morning',moon:'evening',sleep:'sleep',plane:'travel',listen:'audio',clock:'clock',bell:'bell',kaaba:'kaaba',translate:'translation',search:'search',index:'translation',tafsir:'translation'};
const categoryFiles={morning:'morning',evening:'evening',sleep:'sleep',prayer:'prayer',travel:'travel',duas:'dua',selected:'book',tasbih:'beads',tawaf:'kaaba'};
const art=(file,size='small')=>`<img class="m-color m-color-${size} mint-photo" src="mint/${file}.webp" alt="" aria-hidden="true" draggable="false" decoding="async">`;
const mapped=(key,size)=>artFiles[key]?art(artFiles[key],size):'';
const category=key=>categoryFiles[key]?art(categoryFiles[key],'tile'):'';
const glyph=(active)=>`<svg viewBox="0 0 24 24" aria-hidden="true" fill="none" stroke="currentColor" stroke-width="1.55" stroke-linecap="round" stroke-linejoin="round">${active?'<path d="M4 9h4l5-4v14l-5-4H4Zm12-1a6 6 0 0 1 0 8m3-10a9 9 0 0 1 0 12"/>':'<path d="M9 9l4-4v5m0 5v4l-5-4H4V9h3M3 3l18 18"/>'}</svg>`;
const normalize=(v)=>((v%360+540)%360)-180;
function guidance(delta){const a=normalize(delta);return Math.abs(a)<=3?'aligned':Math.abs(a)>=177?'reverse':a>0?'left':'right';}
const coords=(a)=>[152+103*Math.sin(a*Math.PI/180),136-103*Math.cos(a*Math.PI/180)];
function heading(el,angle,actual){
 const ready=Number.isFinite(actual), delta=ready?normalize(actual-angle):0;
 const [x,y]=coords(delta), face=el.querySelector('[data-mint-face]');
 el.toggleAttribute('data-live',ready); face.setAttribute('transform',`rotate(${delta} 152 136)`);
 el.querySelector('[data-mint-arc]').setAttribute('d',`M152 33 A103 103 0 0 ${delta>=0?1:0} ${x.toFixed(2)} ${y.toFixed(2)}`);
 const tip=el.querySelector('[data-mint-tip]'); tip.setAttribute('cx',x.toFixed(2));tip.setAttribute('cy',y.toFixed(2));
 const dash=el.querySelector('[data-mint-dash]');dash.setAttribute('x2',x.toFixed(2));dash.setAttribute('y2',y.toFixed(2));
 return ready?guidance(delta):null;
}
function qiblaDiagram(angle){return `<svg class="mint-qibla-diagram" viewBox="28 0 248 254" aria-hidden="true" data-mint-bearing="${angle}"><g data-mint-live><path class="mint-arc" data-mint-arc fill="none" stroke-width="5" stroke-linecap="round"/><line x1="152" y1="136" x2="152" y2="33" class="mint-dash" data-mint-dash stroke-width="1.65" stroke-dasharray="2 5"/><circle data-mint-tip class="mint-tip" r="4.5"/><g data-mint-face><path d="M152 116 141 148 152 143 163 148Z" class="mint-needle"/></g></g><g transform="translate(138 20)"><path class="mint-kaaba" d="m0 7 14-6 14 6v14l-14 6-14-6Z"/><path d="m1 8 13 5 13-5M1 12l13 5 13-5" fill="none" stroke="#f5e3b7" stroke-width="1.5"/><path d="M20 17v5" stroke="#d2ae69" stroke-width="1.6"/></g></svg>`;}
function prayerList(p,a,state,voices){
 const visible=['fajr','sunrise','dhuhr','asr','maghrib','isha'], prayers=visible.filter(k=>k!=='sunrise');
 const now=Date.now();const current=[...visible].reverse().find(k=>a.items[k]&&+a.items[k]<=now);
 const row=(k)=>{const status=k!=='sunrise'&&prayers.includes(k);let sound='';if(status){const on=state?.enabled===true&&state?.armed===true&&state?.notifications===true&&Boolean(voices?.[k]);const title=!state?mlaunchT('إعدادات الأذان','Adhan settings'):on?mlaunchT('الأذان مجدول؛ عرض الإعدادات','Adhan scheduled; view settings'):mlaunchT('الأذان غير مجدول؛ عرض الإعدادات','Adhan not scheduled; view settings');sound=`<button type="button" class="mint-prayer-sound" data-mpr-tab="adhan" aria-label="${title} · ${mshfPrayerLang(mshfPrayerLabels[k])}">${glyph(on)}</button>`;}else if(k==='sunrise'){sound=`<span class="mint-prayer-sound" role="img" aria-label="${mlaunchT('لا أذان للشروق','No adhan at sunrise')}">${glyph(false)}</span>`;}
 return `<div class="mint-qibla-row${current===k&&k!=='sunrise'?' mint-current':''}"><span>${mshfPrayerLang(mshfPrayerLabels[k])}</span><span>${sound}</span><bdi>${mshfPrayerDateFormat(p,a.items[k])}</bdi></div>`;};
 return `<h3 class="mint-times-title">${mlaunchT('مواقيت الصلاة','Prayer times')}</h3><div class="mint-qibla-list">${visible.map(row).join('')}</div><details class="mint-qibla-extra"><summary>${mlaunchT('أوقات إضافية','More times')}</summary><div class="mint-qibla-list">${['duha','firstThird','midnight'].map(row).join('')}</div></details>`;
}
function homePrayer(){const p=mshfPrayerProfiles();if(!p)return `<section class="mint-home-prayer"><div><strong>${mlaunchT('مواقيت الصلاة','Prayer times')}</strong></div><button type="button" data-ml-go="prayer">${mlaunchT('تحديد الموقع','Set location')}</button></section>`;const a=MushafiSolar.calc(adhan,p);if(!a)return '';const name=mshfPrayerEsc(mshfPrayerDisplayName(p)||mlaunchT('الموقع المحدّد','Saved location'));const label=a.next?mshfPrayerLang(mshfPrayerLabels[a.next[0]]):mlaunchT('غير متاح','Unavailable');return `<section class="mint-home-prayer"><div><small>${mlaunchT('الصلاة القادمة','Next prayer')}</small><strong>${label}</strong></div><button type="button" class="mint-home-location" data-ml-go="prayer"><bdi dir="auto">${name}</bdi></button>${a.next?.[1]?`<bdi class="mint-home-count" id="mint-home-count" dir="ltr" data-next="${+a.next[1]}" aria-label="${mlaunchT('الوقت المتبقّي','Time remaining')}"></bdi>`:''}<div class="mint-home-times">${['fajr','dhuhr','asr','maghrib','isha'].map(k=>`<div${a.next?.[0]===k?' class="mint-next"':''}><span>${mshfPrayerLang(mshfPrayerLabels[k])}</span><bdi>${mshfPrayerDateFormat(p,a.items[k])}</bdi></div>`).join('')}</div></section>`;}
function tickHome(){const el=document.getElementById('mint-home-count');if(!el)return;const left=Math.max(0,Math.ceil((+el.dataset.next-Date.now())/1000));if(!left){if(!el.hasAttribute('data-elapsed')){el.setAttribute('data-elapsed','');void render();}return;}const minutes=Math.floor(left/60)%60, seconds=left%60, hours=Math.floor(left/3600);const txt=(hours?[hours,minutes,seconds]:[minutes,seconds]).map(n=>ard(n).padStart(2,ard(0))).join(':');if(el.textContent!==txt)el.textContent=txt;}
return Object.freeze({art,mapped,category,guidance,normalize,heading,qiblaDiagram,prayerList,homePrayer,tickHome});
})();
