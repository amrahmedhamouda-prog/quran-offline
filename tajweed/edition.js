/* Optional coloured tajweed edition (Dar al-Ma'rifa colour scheme).
   Data: Quran.ws tajweed corpus, CC BY 4.0 (attribution waived inside a product).
   Downloaded on demand and kept on the device; never bundled in the APK. */
(() => {
const txt = (ar, en) => document.documentElement.lang === 'en' ? en : ar;
const ID = 'dar-al-maarifa-v1';
const SRC = {
  ann: 'https://cdn.jsdelivr.net/npm/@quran.ws/tajweed-annotations@0.3.0/uthmani-hafs.json',
  sch: 'https://cdn.jsdelivr.net/npm/@quran.ws/tajweed-schemes@0.3.0/dar-al-maarifa.json',
  text: 'https://cdn.jsdelivr.net/gh/quran-ws/quran-tajweed@v0.5.0/editions/uthmani-hafs.json'
};
const LEGEND = [
  ['مدّ ٦ حركات لزوماً', 'madd-lazim'], ['مدّ واجب ٤ أو ٥ حركات', 'madd-wajib'],
  ['مدّ ٢ أو ٤ أو ٦ جوازاً', 'madd-jaiz'], ['مدّ حركتان', 'madd-2'],
  ['إخفاء ومواقع الغُنّة', 'ghunnah'], ['إدغام وما لا يُلفَظ', 'idgham'],
  ['تفخيم الراء', 'raa-tafkheem'], ['قلقلة', 'qalqalah']
];
const STATE = { pack: null, busy: false, note: '', err: '' };

/* ---------- storage ---------- */
function db() {
  return new Promise((res, rej) => {
    const r = indexedDB.open('mushafi-tajweed', 1);
    r.onupgradeneeded = () => { if (!r.result.objectStoreNames.contains('packs')) r.result.createObjectStore('packs'); };
    r.onsuccess = () => res(r.result);
    r.onerror = () => rej(r.error);
  });
}
async function getPack() {
  try {
    const d = await db();
    return await new Promise((res, rej) => {
      const t = d.transaction('packs', 'readonly').objectStore('packs').get(ID);
      t.onsuccess = () => res(t.result || null); t.onerror = () => rej(t.error);
    });
  } catch (_) { return null; }
}
async function putPack(p) {
  const d = await db();
  return new Promise((res, rej) => {
    const tx = d.transaction('packs', 'readwrite');
    tx.objectStore('packs').put(p, ID);
    tx.oncomplete = () => res(true); tx.onerror = () => rej(tx.error);
  });
}
async function dropPack() {
  const d = await db();
  return new Promise((res) => {
    const tx = d.transaction('packs', 'readwrite');
    tx.objectStore('packs').delete(ID);
    tx.oncomplete = () => res(true); tx.onerror = () => res(false);
  });
}

/* ---------- build the pack from the published corpus ---------- */
async function fetchJson(url) {
  const r = await fetch(url, { mode: 'cors', credentials: 'omit', cache: 'force-cache' });
  if (!r.ok) throw Error('HTTP ' + r.status);
  return r.json();
}
async function build(progress) {
  progress(txt('جارٍ تنزيل بيانات التجويد…', 'Downloading the tajweed data…'));
  const [ann, sch, text] = await Promise.all([fetchJson(SRC.ann), fetchJson(SRC.sch), fetchJson(SRC.text)]);
  progress(txt('جارٍ تجهيز الطبعة…', 'Preparing the edition…'));
  const classes = sch.classes.map(c => ({ id: c.id, color: c.color, prio: c.priority }));
  const exact = new Map(), fam = new Map();
  sch.classes.forEach((c, i) => {
    (c.rules || []).forEach(r => exact.set(r, i));
    (c.hukums || []).forEach(h => fam.set(h, i));
  });
  const clsOf = rule => {
    if (exact.has(rule)) return exact.get(rule);
    const base = rule.replace(/\.[0-9]+$/, '');
    if (exact.has(base)) return exact.get(base);
    if (fam.has(base)) return fam.get(base);
    return -1;
  };
  const ayahs = {};
  const spans = ann.spans || {};
  for (const key in spans) {
    const t = text.ayahs[key];
    if (!t) continue;
    const len = Array.from(t).length, colors = new Int16Array(len).fill(-1);
    const items = [];
    for (const sp of spans[key]) {
      const ci = clsOf(ann.ruleIds[sp[2]]);
      if (ci < 0) continue;
      const fs = sp.length >= 5 ? sp[3] : sp[0], fe = sp.length >= 5 ? sp[4] : sp[1];
      items.push([classes[ci].prio, ci, fs, fe]);
    }
    items.sort((a, b) => b[0] - a[0]);
    for (const [, ci, fs, fe] of items) for (let k = Math.max(0, fs); k < Math.min(len, fe); k++) colors[k] = ci;
    const runs = [];
    for (let k = 0; k < len; k++) {
      const ci = colors[k]; if (ci < 0) continue;
      const last = runs[runs.length - 1];
      if (last && last[1] === k && last[2] === ci) last[1] = k + 1; else runs.push([k, k + 1, ci]);
    }
    ayahs[key] = { t, c: runs };
  }
  const pack = { v: 1, classes, ayahs, surahs: (text.surahs || null), built: Date.now() };
  await putPack(pack);
  return pack;
}

/* ---------- editions dialog row ---------- */
const rowHtml = () => `<h3 class="ed-group">${txt('طبعات ملوّنة', 'Coloured editions')}</h3><ul class="ed-list"><li data-edition="tajweed-dar"><span class="ed-glyph" aria-hidden="true"><svg aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><path d="M4 5c3-1 5 0 8 2 3-2 5-3 8-2v13c-3-1-5 0-8 2-3-2-5-3-8-2zM12 7v13"/><circle cx="12" cy="11" r="1.6" fill="#9a1040" stroke="none"/><circle cx="8.6" cy="9.4" r="1.4" fill="#e8b830" stroke="none"/><circle cx="15.4" cy="9.4" r="1.4" fill="#12a8f0" stroke="none"/><circle cx="12" cy="15" r="1.4" fill="#5e996e" stroke="none"/></svg></span><div class="ed-lines"><strong>${txt('مصحف التجويد الملوّن', 'Colour-coded Tajweed Mushaf')}</strong><small>${txt('دار المعرفة · أحكام ملوّنة · ملف اختياري · ٢.٤ ميجابايت', 'Dar al-Maʿrifa · coloured rules · optional file · 2.4 MB')}</small><small class="tj-status" role="status"></small></div><span class="tj-action"></span></li></ul>`;
function injectRow() {
  const d = document.getElementById('edition-study');
  if (!d || !d.open || d.querySelector('[data-edition="tajweed-dar"]')) return;
  const note = d.querySelector('.ed-note');
  if (!note) return;
  note.insertAdjacentHTML('beforebegin', rowHtml());
  paint();
}
function row() { return document.querySelector('#edition-study [data-edition="tajweed-dar"]'); }
function paint() {
  const r = row(); if (!r) return;
  const act = r.querySelector('.tj-action'), st = r.querySelector('.tj-status');
  st.textContent = STATE.note || (STATE.pack ? txt('محفوظ على الجهاز', 'Saved on device') : '');
  const b = document.createElement('button');
  b.type = 'button'; b.className = 'sh-switch';
  b.textContent = STATE.busy ? txt('جارٍ التنزيل…', 'Downloading…') : STATE.pack ? txt('قراءة', 'Read') : txt('تنزيل', 'Download');
  b.disabled = STATE.busy;
  b.onclick = () => STATE.pack ? openReader(0) : void startDownload();
  act.replaceChildren(b);
}
async function startDownload() {
  if (STATE.busy) return;
  STATE.busy = true; STATE.note = ''; STATE.err = ''; paint();
  try {
    STATE.pack = await build(m => { STATE.note = m; paint(); });
    STATE.note = '';
  } catch (e) {
    STATE.err = String(e && e.message || e);
    STATE.note = txt('تعذّر تنزيل بيانات التجويد. تحقّق من الاتصال وحاول مجددًا.', 'Could not download the tajweed data. Check the connection and try again.');
  } finally { STATE.busy = false; paint(); }
}

/* ---------- reader ---------- */
let surah = 1;
function dialog() {
  let d = document.getElementById('tajweed-study');
  if (d) return d;
  d = document.createElement('dialog');
  d.id = 'tajweed-study'; d.className = 'tj-dialog';
  d.addEventListener('cancel', e => { e.preventDefault(); d.close(); });
  document.body.append(d);
  return d;
}
function esc(s) { return String(s).replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c])); }
function ayahHtml(key, bare) {
  const a = STATE.pack.ayahs[key]; if (!a) return '';
  const ch = Array.from(a.t); const out = []; let pos = 0;
  for (const [s, e, ci] of a.c) {
    if (s > pos) out.push(esc(ch.slice(pos, s).join('')));
    out.push(`<span style="color:${STATE.pack.classes[ci].color}">${esc(ch.slice(s, e).join(''))}</span>`);
    pos = e;
  }
  if (pos < ch.length) out.push(esc(ch.slice(pos).join('')));
  const n = key.split(':')[1];
  const ar = String(n).replace(/[0-9]/g, dd => '٠١٢٣٤٥٦٧٨٩'[dd]);
  const mark = bare ? '' : `<span class="tj-end">\u06DD${ar}</span>`;
  return `<span class="tj-v">${out.join('')}${mark}</span> `;
}
function appData() { try { return (typeof DATA !== 'undefined' && DATA) || window.DATA || null; } catch (_) { return null; } }
function surahMeta() {
  const d = appData(), out = { total: 114, names: {}, ayahs: {} };
  if (d && Array.isArray(d.surahs)) {
    out.total = d.surahs.length || 114;
    d.surahs.forEach((s, i) => { out.names[i + 1] = s.name || s.en || String(i + 1); out.ayahs[i + 1] = s.ayahs || 0; });
  }
  if (!Object.keys(out.ayahs).length) {
    for (const k in STATE.pack.ayahs) { const s = Number(k.split(':')[0]); out.ayahs[s] = (out.ayahs[s] || 0) + 1; }
    out.total = Math.max(...Object.keys(out.ayahs).map(Number), 114);
  }
  return out;
}
function flowHtml() {
  const meta = surahMeta(), count = meta.ayahs[surah] || 0;
  /* every surah opens with the basmalah except Al-Fatiha (it is its first verse)
     and At-Tawbah; taken from 1:1 so it carries the same tajweed colours. */
  let html = (surah !== 1 && surah !== 9) ? `<p class="tj-basmalah">${ayahHtml('1:1', true)}</p>` : '';
  for (let i = 1; i <= count; i++) html += ayahHtml(surah + ':' + i);
  return html;
}
function render() {
  const d = dialog(), meta = surahMeta();
  const name = meta.names[surah] || String(surah);
  const legend = LEGEND.map(([label, id]) => {
    const c = STATE.pack.classes.find(x => x.id === id); if (!c) return '';
    return `<li><span class="tj-sw" style="background:${c.color}"></span>${esc(label)}</li>`;
  }).join('');
  d.innerHTML = `<div class="tj-shell">
    <div class="tj-top"><div><h2>${txt('مصحف التجويد الملوّن', 'Colour-coded Tajweed Mushaf')}</h2>
      <p>${esc(name)} · ${txt('دار المعرفة · رواية حفص عن عاصم', 'Dar al-Maʿrifa · Hafs from Asim')}</p></div>
      <button class="tj-close" type="button" data-tj-close>${txt('إغلاق', 'Close')}</button></div>
    <details class="tj-legend"><summary>${txt('دليل الألوان', 'Colour key')}</summary><ul>${legend}</ul></details>
    <div class="tj-page"><div class="tj-flow">${flowHtml()}</div></div>
    <nav class="tj-bar"><button type="button" data-tj-prev ${surah <= 1 ? 'disabled' : ''}>${txt('السورة السابقة', 'Previous surah')}</button>
      <button type="button" data-tj-next ${surah >= meta.total ? 'disabled' : ''}>${txt('السورة التالية', 'Next surah')}</button></nav>
  </div>`;
  d.querySelector('[data-tj-close]').onclick = () => d.close();
  d.querySelector('[data-tj-prev]').onclick = () => { if (surah > 1) { surah--; render(); d.scrollTop = 0; } };
  d.querySelector('[data-tj-next]').onclick = () => { if (surah < meta.total) { surah++; render(); d.scrollTop = 0; } };
}
function openReader(n) {
  if (!STATE.pack) return;
  let start = Number(n) || 0;
  if (!start) { try { if (typeof cur !== 'undefined' && cur && cur.surah) start = Number(cur.surah) || 0; } catch (_) {} }
  surah = Math.max(1, Math.min(114, start || 1));
  const d = dialog(); render();
  if (!d.open) d.showModal();
  d.scrollTop = 0;
}

/* ---------- sources line ---------- */
function sources() {
  return `<details class="credits"><summary>${txt('مصادر مصحف التجويد الملوّن', 'Colour-coded tajweed mushaf sources')}</summary>
    <p>${txt('أحكام التجويد والنصّ: مشروع Quran.ws، رخصة CC BY 4.0 مع تنازل عن ذكر النسبة داخل التطبيقات.', 'Tajweed annotations and text: Quran.ws, CC BY 4.0 with attribution waived inside a product.')}</p>
    <p><a href="https://github.com/quran-ws/quran-tajweed" target="_blank" rel="noopener noreferrer">github.com/quran-ws/quran-tajweed</a></p>
    <p>${txt('دليل الألوان كما في مطبوع دار المعرفة، بدمشق.', 'Colour legend as printed by Dar al-Maʿrifa, Damascus.')}</p></details>`;
}

/* ---------- wire in ---------- */
const origChoose = window.mshfChooseEdition;
window.mshfChooseEdition = function (...a) {
  const r = origChoose && origChoose.apply(this, a);
  setTimeout(injectRow, 0); setTimeout(injectRow, 120);
  return r;
};
const origSources = window.mshfEditionSources;
window.mshfEditionSources = () => (origSources ? origSources() : '') + sources();
window.mshfTajweedOpen = openReader;
(async () => { STATE.pack = await getPack(); })();
})();
