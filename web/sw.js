// Aprèn comandos Linux: funciona sense connexió. Primer prova la xarxa (per rebre actualitzacions) i, si no n'hi ha, fa servir la còpia desada.
const CACHE = "comandos-v10";
const BASE = ["./", "index.html", "manifest.webmanifest", "jszip.min.js", "icona-192.png", "icona-512.png", "icona-mascara-512.png",
  "fonts/fonts.css", "fonts/ibm-plex-sans-latin-400-normal.woff2", "fonts/ibm-plex-sans-latin-600-normal.woff2", "fonts/ibm-plex-sans-latin-700-normal.woff2",
  "fonts/jetbrains-mono-latin-400-normal.woff2", "fonts/jetbrains-mono-latin-600-normal.woff2"];
self.addEventListener("install", e => { e.waitUntil(caches.open(CACHE).then(c => c.addAll(BASE)).then(() => self.skipWaiting())); });
self.addEventListener("activate", e => { e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim())); });
self.addEventListener("fetch", e => {
  const req = e.request;
  if (req.method !== "GET" || new URL(req.url).origin !== location.origin) return;
  e.respondWith(fetch(req).then(r => { const c = r.clone(); caches.open(CACHE).then(k => k.put(req, c)); return r; })
    .catch(() => caches.match(req).then(r => r || caches.match("index.html"))));
});
