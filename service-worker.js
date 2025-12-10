/**
 * Service Worker - 让应用可以离线访问
 */

const CACHE_NAME = 'christmas-tree-v1';
const urlsToCache = [
  './',
  './index.html',
  './manifest.json'
];

// 安装 Service Worker
self.addEventListener('install', event => {
  console.log('[Service Worker] 安装中...');
  event.waitUntil(
    caches.open(CACHE_NAME)
      .then(cache => {
        console.log('[Service Worker] 缓存文件');
        return cache.addAll(urlsToCache);
      })
      .catch(err => {
        console.warn('[Service Worker] 缓存失败（这是正常的，CDN 资源无法缓存）', err);
      })
  );
  self.skipWaiting();
});

// 激活 Service Worker
self.addEventListener('activate', event => {
  console.log('[Service Worker] 激活中...');
  event.waitUntil(
    caches.keys().then(cacheNames => {
      return Promise.all(
        cacheNames.map(cacheName => {
          if (cacheName !== CACHE_NAME) {
            console.log('[Service Worker] 删除旧缓存:', cacheName);
            return caches.delete(cacheName);
          }
        })
      );
    })
  );
  return self.clients.claim();
});

// 拦截网络请求
self.addEventListener('fetch', event => {
  // 对于 CDN 资源，直接网络请求
  if (event.request.url.includes('unpkg.com') || 
      event.request.url.includes('jsdelivr.net') ||
      event.request.url.includes('cdnjs.cloudflare.com') ||
      event.request.url.includes('googleapis.com')) {
    event.respondWith(fetch(event.request));
    return;
  }

  // 对于本地资源，优先使用网络，失败时使用缓存
  event.respondWith(
    fetch(event.request)
      .then(response => {
        // 如果网络请求成功，克隆响应并更新缓存
        const responseClone = response.clone();
        caches.open(CACHE_NAME).then(cache => {
          cache.put(event.request, responseClone);
        });
        return response;
      })
      .catch(() => {
        // 网络请求失败，尝试从缓存获取
        return caches.match(event.request);
      })
  );
});

