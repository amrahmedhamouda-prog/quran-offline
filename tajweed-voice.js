/* Voice picker, play button and a background-only current-verse shade inside the colored Tajweed reader. */
(()=>{
 const setup=()=>{
  const frame=document.querySelector('#tj-app-frame'),doc=frame?.contentDocument;
  if(!doc?.querySelector('#verses')||doc.querySelector('#tj-voice-row'))return;
  const style=doc.createElement('style');style.textContent='li.tj-reciting{background:#57ae7b36;border-radius:14px;box-shadow:0 0 0 1px #57ae7b66}:root[data-theme=night] li.tj-reciting{background:#78db982b}#tj-voice-row{display:flex;gap:8px;margin-block:10px}#tj-voice-row select{flex:1;min-width:0;min-height:44px;border-radius:12px;padding-inline:8px}#tj-voice-row button{min-height:44px;min-width:92px;border-radius:12px;border:1px solid var(--line);background:var(--card)}';doc.head.append(style);
  const row=doc.createElement('div');row.id='tj-voice-row';const select=doc.createElement('select');select.id='tj-voice';select.setAttribute('aria-label','القارئ');
  for(const r of RECITERS.filter(r=>!r.downloadOnly)){const o=doc.createElement('option');o.value=r.id;o.textContent=`${r.name} · ${r.style}`;o.selected=r.id===state.reciter;select.append(o);}
  const button=doc.createElement('button');button.id='tj-play';button.type='button';
  const label=()=>{const t=playing?'إيقاف مؤقت':'';button.textContent=playing&&!audio.paused&&playing.rid===select.value?t:'تشغيل';};
  const surah=()=>Number(doc.querySelector('#surah').value);
  select.onchange=()=>{const was=playing&&!audio.paused;setReciter(select.value);if(was)void playSurah(select.value,surah());else if(playing)closePlayer();label();};
  button.onclick=()=>{setReciter(select.value);void playSurah(select.value,surah());};
  button.refresh=label;label();
  row.append(select,button);doc.querySelector('#verses').closest('.reading').before(row);
 };
 for(const n of ['playing','pause','ended','emptied'])audio.addEventListener(n,()=>document.querySelector('#tj-app-frame')?.contentDocument?.querySelector('#tj-play')?.refresh?.());
 setInterval(setup,400);
})();
