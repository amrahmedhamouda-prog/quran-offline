'use strict';
const BUILD = '33';
const adhkarAudio = new URL('adhkar-audio-v3.bin',self.registration.scope).href;
const tafsir = new URL('tafsir-muyassar-v1.0.1.json',self.registration.scope).href;
const tafsirReading = new URL('tafsir-reading-v1.json',self.registration.scope).href;
const scope = self.registration.scope;
const prefix = `quran-private-shell:${scope}:`;
const version = `${prefix}${BUILD}`;
const items = ['./','manifest.webmanifest','mushafi-icon-192.png','mushafi-icon-512.png','mushafi-icon-maskable-512.png','mushafi-favicon-32.png',tafsir,tafsirReading,adhkarAudio,'ayah-hash-worker.js','sha256.min.js'];
const urls = new Set(items.map(path => new URL(path, scope).href));
const launch = scope;
const appShell = async response => response.ok && !response.redirected &&
  (response.headers.get('Content-Type') || '').includes('text/html') &&
  (await response.clone().text()).includes(`<meta name="quran-app-release" content="${BUILD}">`);

self.addEventListener('install', event => event.waitUntil((async () => {
  const cache = await caches.open(version);
  // Reuse unchanged, versioned assets from the previous release rather than downloading them again.
  const previous = [32,31,30,29,28,27,26,25,24,23,22,21,20,19,18,17,16,15,14,13,12,11,10,9,8].map(build=>`${prefix}${build}`);
  const prior = await Promise.all((await caches.keys()).filter(key=>previous.includes(key)).map(key=>caches.open(key)));
  for (const url of urls) {
    const saved = (url === tafsir || url === tafsirReading || url === adhkarAudio) ? (await Promise.all(prior.map(cache=>cache.match(url)))).find(Boolean) : null;
    const response = saved || await fetch(url === launch ? new URL('./?v='+BUILD, scope) : url, {cache:'no-store', credentials:'same-origin', redirect:'error'});
    const mime = (response.headers.get('Content-Type') || '').toLowerCase();
    if (!response.ok || (url === launch ? !(await appShell(response)) : url.endsWith('.png') ? !mime.includes('image/png') : url.endsWith('.js') ? !mime.includes('javascript') : url===adhkarAudio ? !mime.includes('octet-stream') && !mime.includes('audio/') : !mime.includes('json') && !mime.includes('webmanifest')))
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
  if (!isLaunch && !urls.has(req.url)) return;
  event.respondWith((async () => {
    // A versioned update link has the same offline shell as the installed icon.
    if(req.url===tafsir||req.url===tafsirReading||req.url===adhkarAudio){const saved=await (await caches.open(version)).match(req.url);if(saved)return saved;}
    try {
      const response = await fetch(req, {cache:'no-store'});
      if (response.ok) return response;
      const cached = await (await caches.open(version)).match(isLaunch ? launch : req.url);
      return cached || response;
    } catch (error) {
      const cached = await (await caches.open(version)).match(isLaunch ? launch : req.url);
      if (cached) return cached;
      throw error;
    }
  })());
});
