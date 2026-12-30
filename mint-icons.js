(() => {
 'use strict';
 // Decorative icon graphics only. Does not change actions, labels, schedules or reader pixels.
 const routes={launcher:{prefs:'settings',dls:'download',daily:'daily',timer:'sleep-timer',translation:'translate',sharepic:'share',find:'search',khatma:'khatma',adhkar:'beads'},quran:{index:'index',tafsir:'tafsir',listen:'headphones'}};
 const art={settings:'settings',download:'download',downloads:'download',index:'index',folder:'folder',clock:'clock',bell:'bell',fonts:'font',search:'search',beads:'beads',shield:'privacy',duas:'dua',listen:'headphones',mic:'mic',sunrise:'sunrise',dawn:'fajr',afternoon:'asr',dusk:'maghrib',sun:'dhuhr',moon:'isha',ruqyah:'ruqyah',family:'family',deceased:'deceased',calamity:'calamity',comprehensive:'comprehensive',istikhara:'istikhara',repentance:'repentance','quran-duas':'quran-duas',bookmark:'bookmark',tafsir:'tafsir',share:'share',plan:'khatma',daily:'daily',translate:'translate'};
 const adh={morning:'sunrise',evening:'isha',tasbih:'beads',sleep:'sleep',prayer:'prayer-rug',travel:'travel',duas:'dua','selected-comprehensive':'comprehensive','selected-repentance':'repentance','selected-ruqyah':'ruqyah','selected-deceased':'deceased','selected-family':'family','selected-quran-index':'quran-duas','selected-calamity':'calamity','selected-istikhara':'istikhara'};
 const ptab={times:'clock',adhan:'adhan'};
 const mints={audio:'headphones',clock:'clock',bell:'bell',morning:'sunrise',evening:'isha',beads:'beads',prayer:'prayer-rug',travel:'travel',search:'search',sleep:'sleep',khatma:'khatma',translation:'translate'};
 const baselineFiles={'mushafi-glass/garden.svg':'garden','mushafi-color/settings.webp':'settings','mushafi-color/downloads.webp':'download','mushafi-color/mic.svg':'mic','mushafi-color/fonts.svg':'font','mushafi-home-color/daily.svg':'daily','mushafi-home-color/plan.svg':'khatma','mushafi-home-color/search.svg':'search','mushafi-home-color/sleep.svg':'sleep-timer','mushafi-home-color/share.svg':'share','mushafi-home-color/translate.svg':'translate'};
 const shades=['fajr','sunrise','dhuhr','asr','maghrib','isha','sunrise','isha','isha'];
 function update(){const route=document.body?.dataset.mglassView;const enhanced=['launcher','quran','adhkar','prayer','dls','listen','prefs','khatma','daily','timer','sharepic','translation','find'];if(!route)return;const photos=[...document.querySelectorAll(enhanced.includes(route)?'#view img,nav.tabbar img':'nav.tabbar img')];
  for(const img of photos){
   const old=img.dataset.m3dOrig||img.getAttribute('src')||'',key=img.closest('[data-ml-go]')?.dataset.mlGo,ad=img.closest('[data-adh-mode]')?.dataset.adhMode,pr=img.closest('[data-mpr-tab]')?.dataset.mprTab;
   const ident=img.closest('nav.tabbar')?({'mint/beads.webp':'beads'}[old]):routes[route]?.[key]||adh[ad]||ptab[pr]||art[img.dataset.art]||baselineFiles[old]||(old.startsWith('mint/')?mints[old.slice(5,-5)]:null);
   if(old==='mushaf-marks/icon.svg')img.classList.add('m3d-quiet-legacy');
   if(ident&&img.dataset.m3dIcon!==ident){img.dataset.m3dOrig=old;img.dataset.m3dIcon=ident;img.src=`mint-3d/${ident}.webp`;img.classList.add('mint-photo','m3d-art');}
  }
  if(route==='prayer')for(const [i,row] of [...document.querySelectorAll('.mint-qibla-row')].entries()){
   const t=row.firstElementChild;if(!t||t.querySelector('.m3d-art'))continue;
   const img=document.createElement('img');img.src=`mint-3d/${shades[i]}.webp`;img.alt='';img.setAttribute('aria-hidden','true');img.decoding='async';img.draggable=false;img.dataset.m3dIcon=shades[i];img.className='m3d-art m3d-prayer';t.prepend(img);
  }
 }
 window.MushafiIconArt=Object.freeze({paint:update});
})();
