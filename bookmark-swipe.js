/* The visible action is the only path that removes a saved bookmark. Swiping alone only reveals it. */
(()=>{
'use strict';
let openRow=null,gesture=null,suppressed=null,tap=null,lastTouch=null;
const rowFor=e=>e.target instanceof Element?e.target.closest('.mshf-swipe-row'):null;
const cardFor=row=>row?.querySelector('.madina-index-card');
const actionFor=row=>row?.querySelector('.mshf-bookmark-delete');
const menuFor=row=>row?.querySelector('.mshf-bookmark-menu');
const side=row=>getComputedStyle(row).direction==='rtl'?1:-1;
const width=row=>parseFloat(getComputedStyle(row).getPropertyValue('--mshf-reveal-width'))||76;
function reveal(row,shown,{focus=false}={}){
 if(openRow&&openRow!==row)reveal(openRow,false);
 const menu=menuFor(row),action=actionFor(row);
 if(!menu||!action)return;
 row.dataset.open=String(shown);
 menu.setAttribute('aria-expanded',String(shown));action.tabIndex=shown?0:-1;action.setAttribute('aria-hidden',String(!shown));
 openRow=shown?row:(openRow===row?null:openRow);
 if(focus)(shown?action:menu).focus({preventScroll:true});
}
function clear(track){if(!track)return;track.row.removeAttribute('data-swiping');track.row.style.removeProperty('--mshf-swipe-space');}
function inIndex(){return cur.tab==='home'&&cur.mushafIndex&&cur.indexMode==='bookmarks';}
function remove(row){
 if(!row.isConnected||!inIndex()||openRow!==row)return;
 const kind=row.dataset.bookmarkKind,key=row.dataset.bookmarkKey;
 if(kind!=='page'&&kind!=='verse')return;
 if(kind==='page'&&!validMadinahPage(key)||kind==='verse'&&(!/^\d{1,3}:\d{1,3}$/.test(key)||!mshfValidAyah(...key.split(':').map(Number))))return;
 const f=kind==='page'?'pages':'verses', saved=store.get(mshfPinKey,null);
 if(!saved||Array.isArray(saved)||!Array.isArray(saved[f]))return;
 const remain=saved[f].filter(v=>kind==='page'?validMadinahPage(v)!==Number(key):v!==key);
 if(remain.length===saved[f].length)return;
 if(!mshfPersist(mshfPinKey,{...saved,[f]:remain}))return;
 const rows=[...document.querySelectorAll('.mshf-swipe-row:not([hidden])')];
 const at=rows.indexOf(row), next=rows[at+1]||rows[at-1], nextKey=next?.dataset.bookmarkKey;
 const list=document.querySelector('#madina-index-list');
 openRow=null;list.innerHTML=madinaIndexCards('bookmarks');filterMadinaIndex(document.querySelector('#madina-index-search').value);
 const rest=[...list.querySelectorAll('.mshf-swipe-row:not([hidden])')];
 const restore=rest.find(r=>r.dataset.bookmarkKey===nextKey&&r.dataset.bookmarkKind===next?.dataset.bookmarkKind)||rest[0];
 (cardFor(restore)||document.querySelector('[data-index-mode="bookmarks"]'))?.focus({preventScroll:true});
 const ar=kind==='page'?'مُسحت مرجعية الصفحة.':'مُسحت مرجعية الآية.';
 const message=mlaunchT(ar,kind==='page'?'Page bookmark removed.':'Verse bookmark removed.');
 toast(message);const live=document.querySelector('#mshf-bookmark-status');if(live)live.textContent=message;
}
document.addEventListener('pointerdown',e=>{
 if(openRow&&!openRow.isConnected)openRow=null;
 const row=rowFor(e);if(openRow&&openRow!==row)reveal(openRow,false);
 if(!e.isPrimary)tap=null;
 else if(e.pointerType==='touch'&&e.button===0&&openRow===row&&e.target.closest('.mshf-bookmark-delete,.mshf-bookmark-menu'))tap={row,button:e.target.closest('button'),id:e.pointerId,x:e.clientX,y:e.clientY};
 else if(e.pointerType==='touch'&&e.button===0&&inIndex()&&row&&e.target.closest('.mshf-bookmark-menu'))tap={row,button:e.target.closest('button'),id:e.pointerId,x:e.clientX,y:e.clientY};
 if(gesture&&!e.isPrimary){clear(gesture);gesture=null;return;}
 if(!e.isPrimary||!inIndex()||!row||!cardFor(row)?.contains(e.target)||e.button!==0)return;
 gesture={row,id:e.pointerId,x:e.clientX,y:e.clientY,start:e.timeStamp,rtl:side(row),active:false,wasOpen:row.dataset.open==='true'};
},{passive:true});
document.addEventListener('pointermove',e=>{
 if(tap?.id===e.pointerId&&Math.hypot(e.clientX-tap.x,e.clientY-tap.y)>12)tap=null;
 const g=gesture;if(!g||g.id!==e.pointerId||!g.row.isConnected)return;
 const dx=e.clientX-g.x,dy=e.clientY-g.y;
 if(!g.active&&Math.abs(dy)>10&&Math.abs(dy)>=Math.abs(dx)){gesture=null;return;}
 if(!g.active&&Math.abs(dx)>10&&Math.abs(dx)>Math.abs(dy)*1.3){g.active=true;g.row.dataset.swiping='true';try{g.row.setPointerCapture(e.pointerId);}catch(_){}}
 if(!g.active)return;
 const w=width(g.row),n=Math.min(w,Math.max(0,(g.wasOpen?w:0)+dx*g.rtl));
 g.row.style.setProperty('--mshf-swipe-space',`${n}px`);
},{passive:true});
function end(e,cancel){
 const g=gesture;if(!g||g.id!==e.pointerId)return;gesture=null;clear(g);
 if(!g.active||cancel||!g.row.isConnected)return;
 const delta=(e.clientX-g.x)*g.rtl,dy=Math.abs(e.clientY-g.y), valid=Math.abs(delta)>dy*1.25;
 if(valid&&delta>=36)reveal(g.row,true);else if(valid&&delta<=-32)reveal(g.row,false);
 suppressed={row:g.row,until:performance.now()+350};
}
document.addEventListener('pointerup',e=>{
 end(e,false);
 const t=tap;if(t?.id!==e.pointerId)return;tap=null;
 if(!t.row.isConnected||!inIndex()||Math.hypot(e.clientX-t.x,e.clientY-t.y)>12||document.elementFromPoint(e.clientX,e.clientY)?.closest('button')!==t.button)return;
 // A tap must begin and end on the same shown control; the swipe cannot commit a removal.
 if(t.button===actionFor(t.row))remove(t.row);else reveal(t.row,openRow!==t.row,{focus:true});
 lastTouch={button:t.button,until:performance.now()+500};
},{passive:true});
document.addEventListener('pointercancel',e=>{if(tap?.id===e.pointerId)tap=null;end(e,true);},{passive:true});
document.addEventListener('click',e=>{
 const row=rowFor(e);if(lastTouch&&e.detail>0&&performance.now()<lastTouch.until&&e.target.closest('button')===lastTouch.button){e.preventDefault();e.stopImmediatePropagation();lastTouch=null;return;}
 if(suppressed&&performance.now()>suppressed.until)suppressed=null;
 if(row&&suppressed?.row===row&&e.detail>0&&!e.target.closest('.mshf-bookmark-delete,.mshf-bookmark-menu')){
  suppressed=null;e.preventDefault();e.stopImmediatePropagation();return;
 }
 if(row&&e.target.closest('.mshf-bookmark-menu')){e.preventDefault();reveal(row,openRow!==row,{focus:true});return;}
 if(row&&e.target.closest('.mshf-bookmark-delete')){e.preventDefault();remove(row);}
},true);
document.addEventListener('keydown',e=>{if(e.key==='Escape'&&openRow?.isConnected&&inIndex()){e.preventDefault();e.stopPropagation();reveal(openRow,false,{focus:true});}},true);
})();
