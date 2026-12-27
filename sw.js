'use strict';
const BUILD = '36';
const adhkarAudio = new URL('adhkar-audio-v3.bin',self.registration.scope).href;
const tafsir = new URL('tafsir-muyassar-v1.0.1.json',self.registration.scope).href;
const tafsirReading = new URL('tafsir-reading-v1.json',self.registration.scope).href;
const scope = self.registration.scope;
const prefix = `quran-private-shell:${scope}:`;
const version = `${prefix}${BUILD}`;
const items = ['./','portable.js','portable.css','khatma/engine.js','khatma/storage.js','khatma/ui.js','khatma/style.css','daily/style.css','daily/edition.json','mint-3d/daily.webp','mint-3d/khatma.webp','mint-3d/settings.webp','mint-3d/index.webp','mint-3d/translate.webp','mint-3d/tafsir.webp','mint-3d/headphones.webp','mint-3d/download.webp','mint-3d/bookmark.webp','manifest.webmanifest','mushafi-icon-192.png','mushafi-icon-512.png','mushafi-icon-maskable-512.png','mushafi-favicon-32.png',tafsir,tafsirReading,adhkarAudio,'ayah-hash-worker.js','sha256.min.js',...["language-assets/config.js","language-assets/runtime.js","language-assets/locale.css","language-assets/publisher-pages.mjs","language-assets/renderer/legacy/build/pdf.mjs","language-assets/renderer/legacy/build/pdf.worker.mjs","language-assets/hisn/af.json","language-assets/hisn/am.json","language-assets/hisn/as.json","language-assets/hisn/az.json","language-assets/hisn/bn.json","language-assets/hisn/bs.json","language-assets/hisn/cs.json","language-assets/hisn/da.json","language-assets/hisn/dv.json","language-assets/hisn/dyo.json","language-assets/hisn/en.json","language-assets/hisn/es.json","language-assets/hisn/fa.json","language-assets/hisn/fr.json","language-assets/hisn/gu.json","language-assets/hisn/ha.json","language-assets/hisn/hi.json","language-assets/hisn/ht.json","language-assets/hisn/hu.json","language-assets/hisn/id.json","language-assets/hisn/ig.json","language-assets/hisn/ka.json","language-assets/hisn/kn.json","language-assets/hisn/ky.json","language-assets/hisn/lo.json","language-assets/hisn/mk.json","language-assets/hisn/ms.json","language-assets/hisn/my.json","language-assets/hisn/ne.json","language-assets/hisn/nl.json","language-assets/hisn/no.json","language-assets/hisn/om.json","language-assets/hisn/prs.json","language-assets/hisn/ps.json","language-assets/hisn/pt.json","language-assets/hisn/ru.json","language-assets/hisn/si.json","language-assets/hisn/sq.json","language-assets/hisn/sr.json","language-assets/hisn/sw.json","language-assets/hisn/ta.json","language-assets/hisn/tg.json","language-assets/hisn/tl.json","language-assets/hisn/tr.json","language-assets/hisn/uk.json","language-assets/hisn/ur.json","language-assets/hisn/vi.json","language-assets/hisn/zh.json","language-assets/hisn/zu.json","language-assets/quran/lezgian-1.json","language-assets/quran/korean-1.json","language-assets/quran/lingala-1.json","language-assets/quran/soumaliya-1.json","language-assets/quran/iranouniya-1.json","language-assets/quran/sawahili-1.json","language-assets/quran/chichewa-2.json","language-assets/quran/zulu-1.json","language-assets/quran/spanish-nqt.json","language-assets/quran/chinese-nqt-1.json","language-assets/page-indices/telugu-1.json","language-assets/page-indices/japanese-1.json","language-assets/page-indices/azerbaijani-1.json","language-assets/page-indices/avar-1.json","language-assets/page-indices/hindi-1.json","language-assets/page-indices/kyrgyz-1.json","language-assets/page-indices/kurdish-kurmanji-1.json","language-assets/page-indices/nko-1.json","language-assets/page-indices/urdu.json","language-assets/page-indices/german.json","language-assets/page-indices/amharic-1.json","language-assets/page-indices/thai-1.json","language-assets/page-indices/milibari-1.json","language-assets/page-indices/dari-1.json","language-assets/page-indices/folani-1.json","language-assets/page-indices/tagalog-1.json","language-assets/page-indices/indonesian-1.json","language-assets/page-indices/kannada-1.json","language-assets/page-indices/kurdish-surani-1.json","language-assets/page-indices/turkish-1.json","language-assets/page-indices/malay-1.json","language-assets/page-indices/balochi-1.json","language-assets/page-indices/basaa-1.json","language-assets/page-indices/afar-1.json","language-assets/page-indices/avar-2.json","language-assets/page-indices/nepali-1.json","language-assets/page-indices/bengali-2-1.json","language-assets/page-indices/pashto-1.json","language-assets/page-indices/pashto-2.json","language-assets/page-indices/vietnamese-1.json","language-assets/page-indices/bengali-1-1.json","language-assets/page-indices/persian-1.json","language-assets/page-indices/dagbani-1.json","language-assets/page-indices/mandariya-1.json","language-assets/page-indices/tamazight-arabic-1.json","language-assets/page-indices/tajik-1.json","mint/book.webp","mint/kaaba.webp","mint/beads.webp","mint/dua.webp","mint/evening.webp","mint/morning.webp","mint-3d/sunrise.webp","mint-3d/isha.webp","mint-3d/beads.webp","mint-3d/comprehensive.webp","mint-3d/quran-duas.webp","mint-3d/dua.webp","pilgrimage-duas.css","mushafi-verse-highlight.css","mushafi-verse-highlight.js","reader-voice.js","ayah-times/maher_m.json","ayah-ends/maher_m.json","ayah-times/saber_m.json","ayah-ends/saber_m.json"]];
const urls = new Set(items.map(path => new URL(path, scope).href));
const launch = scope;
const appShell = async response => response.ok && !response.redirected &&
  (response.headers.get('Content-Type') || '').includes('text/html') &&
  (await response.clone().text()).includes(`<meta name="quran-app-release" content="${BUILD}">`);

self.addEventListener('install', event => event.waitUntil((async () => {
  const cache = await caches.open(version);
  // Reuse unchanged, versioned assets from the previous release rather than downloading them again.
  const previous = [34,33,32,31,30,29,28,27,26,25,24,23,22,21,20,19,18,17,16,15,14,13,12,11,10,9,8].map(build=>`${prefix}${build}`);
  const prior = await Promise.all((await caches.keys()).filter(key=>previous.includes(key)).map(key=>caches.open(key)));
  for (const url of urls) {
    const saved = (url === tafsir || url === tafsirReading || url === adhkarAudio) ? (await Promise.all(prior.map(cache=>cache.match(url)))).find(Boolean) : null;
    const response = saved || await fetch(url === launch ? new URL('./?v='+BUILD, scope) : url, {cache:'no-store', credentials:'same-origin', redirect:'error'});
    const mime = (response.headers.get('Content-Type') || '').toLowerCase();
    if (!response.ok || (url === launch ? !(await appShell(response)) : /\.(png|webp)$/.test(url) ? !mime.includes('image/') : /\.m?js$/.test(url) ? !mime.includes('javascript') : url.endsWith('.css') ? !mime.includes('text/css') : url===adhkarAudio ? !mime.includes('octet-stream') && !mime.includes('audio/') : !mime.includes('json') && !mime.includes('webmanifest')))
      throw new Error('The app files could not be saved for offline use.');
    await cache.put(url, response);
  }
  await self.skipWaiting();
})()));

self.addEventListener('activate', event => event.waitUntil((async () => {
  for (const key of await caches.keys()) if (key.startsWith(prefix) && key !== version) await caches.delete(key);
  await self.clients.claim();
})()));

self.addEventListener('fetch', event => {
  const req = event.request;
  if (req.method !== 'GET' || !req.url.startsWith(scope)) return;
  const url = new URL(req.url);
  const isLaunch = req.mode === 'navigate' && (url.pathname === new URL(scope).pathname || url.pathname === new URL('index.html', scope).pathname);
  const rendererDependency=/\/language-assets\/renderer\/(?:cmaps|wasm|standard_fonts)\//.test(url.pathname);
  if (!isLaunch && !urls.has(req.url)&&!rendererDependency) return;
  event.respondWith((async () => {
    // A versioned update link has the same offline shell as the installed icon.
    if(req.url===tafsir||req.url===tafsirReading||req.url===adhkarAudio){const saved=await (await caches.open(version)).match(req.url);if(saved)return saved;}
    try {
      const response = await fetch(req, {cache:'no-store'});
      if (response.ok) {if(rendererDependency)await (await caches.open(version)).put(req.url,response.clone());return response;}
      const cached = await (await caches.open(version)).match(isLaunch ? launch : req.url);
      return cached || response;
    } catch (error) {
      const cached = await (await caches.open(version)).match(isLaunch ? launch : req.url);
      if (cached) return cached;
      throw error;
    }
  })());
});

self.addEventListener('message', event => { if(event.data === 'mushafi-shell-build' && event.ports[0]) event.ports[0].postMessage(BUILD); });
