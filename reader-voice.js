/* Choose the reciter from inside the Madinah reader. Uses the app's own setReciter/playSurah. */
(()=>{
 const add=()=>{
  const bar=document.querySelector('#madina-reader-toolbar');if(!bar||bar.querySelector('#madina-voice'))return;
  const row=document.createElement('label');row.className='madina-panel-row';row.style.cssText='display:flex;gap:8px;align-items:center;justify-content:center;font-size:14px;padding:4px 8px';
  const select=document.createElement('select');select.id='madina-voice';select.style.cssText='flex:1;max-width:280px;min-height:36px;border-radius:10px;font:inherit;padding:2px 8px';
  for(const r of RECITERS.filter(r=>!r.downloadOnly))select.add(new Option(`${r.name} · ${r.style}`,r.id,false,r.id===state.reciter));
  select.onchange=()=>{const was=playing&&!playing.clip&&!audio.paused?playing.s:0;setReciter(select.value);if(was)void playSurah(select.value,was);else if(playing)closePlayer();};
  row.append('القارئ',select);bar.append(row);
 };
 new MutationObserver(add).observe(document.querySelector('#view'),{childList:true,subtree:true});add();
})();
