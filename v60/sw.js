// Augmente ce numéro à chaque mise à jour des fichiers pour forcer le rafraîchissement.
const CACHE = 'v60-compagnon-v2';
const FILES = ['./', './index.html', './manifest.webmanifest', './icon-192.png', './icon-512.png'];

self.addEventListener('install', e => {
  e.waitUntil(caches.open(CACHE).then(c => c.addAll(FILES)).then(() => self.skipWaiting()));
});
self.addEventListener('activate', e => {
  e.waitUntil(caches.keys()
    .then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k))))
    .then(() => self.clients.claim()));
});
// Réponse immédiate depuis le cache (hors ligne), et mise à jour du cache en arrière-plan
// quand le réseau est là : une nouvelle version est visible au lancement suivant.
self.addEventListener('fetch', e => {
  if (e.request.method !== 'GET' || !e.request.url.startsWith(self.location.origin)) return;
  // Les données des communes de la SCA Water Map pèsent 20 Mo : on ne les garde pas en cache.
  if (e.request.url.endsWith('/sca-water-map/communes.json')) return;
  e.respondWith(caches.open(CACHE).then(async c => {
    const hit = await c.match(e.request, { ignoreSearch: true });
    const net = fetch(e.request).then(r => { if (r.ok) c.put(e.request, r.clone()); return r; }).catch(() => hit);
    if (hit) { e.waitUntil(net); return hit; }
    return net;
  }));
});
