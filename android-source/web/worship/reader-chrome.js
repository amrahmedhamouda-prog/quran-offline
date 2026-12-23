(function(g){'use strict';
 const root=document.documentElement;
 const native=()=>g.Capacitor?.isNativePlatform?.()&&g.Capacitor?.isPluginAvailable?.('MushafiReaderChrome')?g.Capacitor.Plugins.MushafiReaderChrome:null;
 let timer=0, last='', turn=0, force=false;
 const channels=(s)=>s?.match(/[\d.]+/g)?.map(Number);
 const hex=n=>Math.max(0,Math.min(255,Math.round(n))).toString(16).padStart(2,'0');
 function solid(color, bg){
  const s=String(color).trim(); if(/^#[a-f\d]{6}$/i.test(s))return s.toLowerCase();
  if(!/^rgba?\(/i.test(s))return bg;
  const n=channels(s);if(!n||n.length<3)return bg;
  const old=bg.slice(1).match(/../g).map(x=>parseInt(x,16));const a=n[3]??1;
  return '#'+n.slice(0,3).map((v,i)=>hex(v*a+old[i]*(1-a))).join('');
 }
 function schedule(recheck=false){
  force||=recheck;if(timer)return;
  timer=requestAnimationFrame(()=>{
   timer=0;const again=force;force=false;
   if(!document.body.dataset.mglassView||root.hasAttribute('data-mshf-boot')||!document.querySelector('#view')?.firstElementChild)return;
   const base=solid(getComputedStyle(root).getPropertyValue('--bg'),'#f3efe7');
   const top=solid(getComputedStyle(document.body).backgroundColor,base);
   const nav=document.querySelector('nav.tabbar');
   const bottom=nav&&getComputedStyle(nav).display!=='none'?solid(getComputedStyle(nav).backgroundColor,top):top;
   const current=top+bottom;if(current===last&&!again)return;last=current;const id=++turn;
   void Promise.resolve().then(()=>native()?.apply({top,bottom})).catch(()=>{if(id===turn)last='';});
  });
 }
 function start(){if(!native())return;
  // On Android 120+ WebViews use Capacitor's existing reserved system-bar insets, not a second CSS inset.
  const viewport=document.querySelector('meta[name=viewport]');if(viewport?.content.includes('viewport-fit=cover'))viewport.content=viewport.content.replace('viewport-fit=cover','viewport-fit=auto');
  const observer=new MutationObserver(()=>schedule());
  observer.observe(root,{attributes:true,attributeFilter:['data-mshf-boot','data-theme']});
  observer.observe(document.body,{attributes:true,attributeFilter:['data-mglass-view','class']});
  window.addEventListener('resize',()=>schedule(true),{passive:true});window.addEventListener('focus',()=>schedule(true));
  document.addEventListener('visibilitychange',()=>{if(!document.hidden)schedule(true);});
  schedule(true);
 }
 g.MushafiReaderChromeUI=Object.freeze({start});
})(globalThis);
