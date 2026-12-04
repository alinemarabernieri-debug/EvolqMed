
const APP_CACHE = 'meu-banco-medico-legista-2026.12.04.01';

self.addEventListener('install', event => {
  event.waitUntil(Promise.resolve());
});

self.addEventListener('activate', event => {
  event.waitUntil((async () => {
    const keys = await caches.keys();

    await Promise.all(
      keys
        .filter(key =>
          key.startsWith('meu-banco-medico-legista-') &&
          key !== APP_CACHE
        )
        .map(key => caches.delete(key))
    );

    await self.clients.claim();
  })());
});

self.addEventListener('message', event => {
  if (event.data && event.data.type === 'SKIP_WAITING') {
    self.skipWaiting();
  }
});

// Não guarda HTML nem API em cache.
self.addEventListener('fetch', event => {
  const request = event.request;

  if (request.method !== 'GET') return;

  const url = new URL(request.url);

  if (url.origin !== self.location.origin) return;

  if (
    request.mode === 'navigate' ||
    url.pathname.endsWith('/version.json')
  ) {
    event.respondWith(
      fetch(request, { cache: 'no-store' })
    );
  }
});
