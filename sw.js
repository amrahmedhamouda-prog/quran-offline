const BUILD = "36c1acf3fb88d590";
'use strict';
const scope = self.registration.scope;
const prefix = `quran-private-shell:${scope}:`;
const version = `${prefix}${BUILD}`;
const items = ['./','manifest.webmanifest','icon-192.png','icon-512.png','icon-maskable-512.png'];
const urls = new Set(items.map(path => new URL(path, scope).href));
const launch = scope;
const appShell = async response => response.ok && !response.redirected &&
  (response.headers.get('Content-Type') || '').includes('text/html') &&
  (await response.clone().text()).includes('<meta name="quran-app-shell" content="1">');

self.addEventListener('install', event => event.waitUntil((async () => {
  const cache = await caches.open(version);
  for (const url of urls) {
    const response = await fetch(url, {cache:'no-store', credentials:'same-origin', redirect:'error'});
    const mime = (response.headers.get('Content-Type') || '').toLowerCase();
    if (!response.ok || (url === launch ? !(await appShell(response)) : url.endsWith('.png') ? !mime.includes('image/png') : !mime.includes('json') && !mime.includes('webmanifest')))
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
  if (!(req.url === scope || urls.has(req.url))) return;
  event.respondWith((async () => {
    // Only an offline/network failure uses the saved local copy.
    try { return await fetch(req, {cache:'no-store'}); }
    catch (error) {
      const cached = await (await caches.open(version)).match(req.url === scope ? launch : req.url);
      if (cached) return cached;
      throw error;
    }
  })());
});
