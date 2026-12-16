/* Network-only administrator app: never store customer or authentication data offline. */
self.addEventListener('install', () => self.skipWaiting());
self.addEventListener('activate', event => event.waitUntil(self.clients.claim()));
self.addEventListener('fetch', event => {
  const request = event.request;
  const url = new URL(request.url);
  if (request.mode !== 'navigate' || url.origin !== self.location.origin ||
      !url.pathname.startsWith('/admin/')) return;
  event.respondWith(fetch(request, {cache: 'no-store'}).catch(() => new Response(
    '<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>WINCHEN Admin</title><body style="background:#10100e;color:#fff;font:16px system-ui;padding:2rem"><h1>WINCHEN Admin</h1><p>You are offline. Reconnect to the internet to manage your website.</p><a style="color:#e8bd73" href="/admin/">Try again</a></body></html>',
    {headers: {'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'no-store'}}
  )));
});
