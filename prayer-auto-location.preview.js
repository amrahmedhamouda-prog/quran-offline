(function(root){
 'use strict';
 const interval=15*60*1000, moveKm=8;
 const valid=(x,y)=>Number.isFinite(x)&&Number.isFinite(y)&&Math.abs(x)<=90&&Math.abs(y)<=180;
 function distance(a,b){
  if(!a||!b||!valid(+a.lat,+a.lon)||!valid(+b.lat,+b.lon)) return Infinity;
  const t=Math.PI/180,z=Math.sin((+b.lat-+a.lat)*t/2)**2+Math.cos(+a.lat*t)*Math.cos(+b.lat*t)*Math.sin((+b.lon-+a.lon)*t/2)**2;
  return 12742*Math.asin(Math.sqrt(Math.min(1,Math.max(0,z))));
 }
 function moved(before,after){return !before||before.zone!==after.zone||distance(before,after)>=moveKm;}
 function create(cfg){
  let timer=null,busy=false,epoch=0,retryAt=0;
  function stop(){if(timer!==null)cfg.clearTimer(timer);timer=null;}
  function ready(){return cfg.enabled()&&cfg.foreground()&&cfg.online();}
  function refresh(){
   stop();
   if(!cfg.enabled())return;
   if(!cfg.foreground())return;
   if(!cfg.online()){cfg.show('offline');return;}
   if(busy)return;
   const t=cfg.now(),at=cfg.lastAttempt(),delay=!at||at>t?0:Math.max(0,interval-(t-at));
   timer=cfg.setTimer(()=>{timer=null;void run(false);},Math.max(delay,retryAt-t));
  }
  async function run(interactive){
   stop();
   if(!ready()||busy){refresh();return;}
   const t=cfg.now();if(!interactive&&cfg.lastAttempt()&&t>=cfg.lastAttempt()&&t-cfg.lastAttempt()<interval){refresh();return;}
   const ticket=epoch;
   const current=()=>ticket===epoch&&ready();
   busy=true;
   cfg.show('checking');
   try{
    const fix=await cfg.fix(interactive);
    if(!current())return;
    retryAt=0;cfg.recordAttempt(t);
    if(!fix||!valid(fix.lat,fix.lon))throw {code:'UNAVAILABLE'};
    const status=await cfg.use(fix,current);
    if(current()&&status)cfg.show(status);
   }catch(err){
    if(ticket!==epoch||!cfg.enabled()||!cfg.foreground())return;
    const code=err?.code;
    if(code==='SUSPENDED'||code==='OFFLINE'){retryAt=cfg.now()+30000;cfg.show(code==='OFFLINE'?'offline':'saved');return;}
    if(current()){retryAt=0;cfg.recordAttempt(t);}
    cfg.show(!cfg.online()||code==='OFFLINE'?'offline':code==='NO_PERMISSION'?'permission':'unavailable');
   }finally{busy=false;refresh();}
  }
  const invalidate=()=>{epoch++;retryAt=0;stop();};
  return Object.freeze({refresh,run,invalidate,isBusy:()=>busy});
 }
 const api=Object.freeze({create,distance,moved,interval});
 if(typeof module==='object'&&module.exports)module.exports=api;
 else root.MushafiAutoLocation=api;
})(globalThis);
