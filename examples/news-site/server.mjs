import { createServer } from 'node:http';
import { readFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { pathToFileURL } from 'node:url';
import { publicArticles, topics } from './articles.mjs';

const css = readFileSync(new URL('./style.css', import.meta.url));
const siteName = 'Bản tin Phố';
const escape = (text) => String(text).replace(/[&<>"']/g, (char) => ({
  '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;',
})[char]);

const articlePath = (article) => '/bai-viet/' + article.slug;
const topicPath = (topic) => '/chuyen-muc/' + topic;
const navigation = Object.entries(topics).map(([slug, title]) =>
  '<a href="' + topicPath(slug) + '">' + escape(title) + '</a>').join('');

function page({ title, description, canonical, body, article }) {
  const pageTitle = title === siteName ? title : title + ' | ' + siteName;
  const metadata = canonical
    ? '<link rel="canonical" href="' + escape(canonical) + '">' +
      '<meta property="og:title" content="' + escape(pageTitle) + '">' +
      '<meta property="og:description" content="' + escape(description) + '">' +
      '<meta property="og:url" content="' + escape(canonical) + '">' +
      '<meta property="og:type" content="' + (article ? 'article' : 'website') + '">'
    : '<meta name="robots" content="noindex">';
  const structured = article ? '<script type="application/ld+json">' + JSON.stringify({
    '@context': 'https://schema.org',
    '@type': 'NewsArticle',
    headline: article.title,
    description: article.summary,
    datePublished: article.publishAt,
    author: { '@type': 'Person', name: article.author },
    mainEntityOfPage: canonical,
  }).replaceAll('<', '\\u003c') + '</script>' : '';
  return '<!doctype html><html lang="vi"><head><meta charset="utf-8">' +
    '<meta name="viewport" content="width=device-width, initial-scale=1">' +
    '<title>' + escape(pageTitle) + '</title><meta name="description" content="' +
    escape(description) + '">' + metadata + structured + '<link rel="stylesheet" href="/style.css">' +
    '</head><body><header><a class="brand" href="/">' + siteName +
    '</a><nav aria-label="Chuyên mục">' + navigation + '</nav></header><main>' + body +
    '</main><footer>Website mẫu CCGR · Nội dung minh họa</footer></body></html>';
}

function card(article) {
  return '<article class="card"><p class="label">' + escape(topics[article.topic]) +
    '</p><h2><a href="' + articlePath(article) + '">' + escape(article.title) +
    '</a></h2><p>' + escape(article.summary) + '</p></article>';
}

export function createNewsServer({ publicOrigin = 'http://127.0.0.1:3000', clock = Date.now } = {}) {
  const origin = new URL(publicOrigin);
  if (!['http:', 'https:'].includes(origin.protocol) || origin.username || origin.password ||
      origin.pathname !== '/' || origin.search || origin.hash) throw new Error('PUBLIC_ORIGIN must be an HTTP(S) origin.');
  const urlFor = (path) => new URL(path, origin).href;
  return createServer((req, res) => {
    function send(status, type, body, headers = {}) {
      res.writeHead(status, { 'Content-Type': type, 'X-Content-Type-Options': 'nosniff', ...headers });
      res.end(req.method === 'HEAD' ? undefined : body);
    }
    const html = 'text/html; charset=utf-8';
    const plain = 'text/plain; charset=utf-8';
    if (!['GET', 'HEAD'].includes(req.method)) {
      return send(405, plain, 'Method not allowed', { Allow: 'GET, HEAD' });
    }
    let path;
    try {
      path = new URL(req.url, origin).pathname;
    } catch {
      return send(400, plain, 'Invalid URL');
    }
    if (path === '/style.css') return send(200, 'text/css; charset=utf-8', css);
    if (path === '/robots.txt') return send(200, plain, 'User-agent: *\nSitemap: ' + urlFor('/sitemap.xml') + '\n');

    const published = publicArticles(clock());
    if (path === '/sitemap.xml') {
      const paths = ['/', ...Object.keys(topics).map(topicPath), ...published.map(articlePath)];
      const entries = paths.map((item) => '<url><loc>' + escape(urlFor(item)) + '</loc></url>').join('');
      return send(200, 'application/xml; charset=utf-8',
        '<?xml version="1.0" encoding="UTF-8"?><urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' +
        entries + '</urlset>');
    }

    if (path === '/') return send(200, html, page({
      title: siteName,
      description: 'Tin về đô thị, công nghệ và đời sống trong khu phố.',
      canonical: urlFor(path),
      body: '<section class="hero"><p class="label">ĐÔ THỊ · CÔNG NGHỆ · ĐỜI SỐNG</p>' +
        '<h1>Chuyện quanh phố</h1><p>Tin địa phương và những thay đổi nhỏ trong đời sống mỗi ngày.</p></section>' +
        '<section aria-labelledby="latest"><h2 id="latest">Tin mới</h2><div class="grid">' +
        published.map(card).join('') + '</div></section>',
    }));

    const topic = Object.keys(topics).find((slug) => topicPath(slug) === path);
    if (topic) {
      const cards = published.filter((article) => article.topic === topic).map(card).join('');
      return send(200, html, page({
        title: topics[topic],
        description: 'Tin mới trong chuyên mục ' + topics[topic],
        canonical: urlFor(path),
        body: '<h1>' + escape(topics[topic]) + '</h1><div class="grid">' +
          (cards || '<p>Chưa có bài đã xuất bản.</p>') + '</div>',
      }));
    }

    const article = published.find((item) => articlePath(item) === path);
    if (article) return send(200, html, page({
      title: article.title, description: article.summary, canonical: urlFor(path), article,
      body: '<article class="story"><a class="label" href="' + topicPath(article.topic) + '">' +
        escape(topics[article.topic]) + '</a><h1>' + escape(article.title) +
        '</h1><p class="intro">' + escape(article.summary) + '</p><p class="byline">' +
        escape(article.author) + ' · <time datetime="' + escape(article.publishAt) + '">' +
        new Intl.DateTimeFormat('vi-VN', { dateStyle: 'long', timeZone: 'Asia/Ho_Chi_Minh' })
          .format(new Date(article.publishAt)) + '</time></p><p>' + escape(article.body) + '</p></article>',
    }));

    return send(404, html, page({
      title: 'Không tìm thấy trang',
      description: 'Đường dẫn này không có nội dung công khai.',
      body: '<h1>Không tìm thấy trang</h1><p><a href="/">Về trang chủ</a></p>',
    }));
  });
}

if (process.argv[1] && import.meta.url === pathToFileURL(resolve(process.argv[1])).href) {
  const port = Number(process.env.PORT ?? 3000);
  if (!Number.isInteger(port) || port < 1 || port > 65535) throw new Error('PORT must be between 1 and 65535.');
  createNewsServer({ publicOrigin: process.env.PUBLIC_ORIGIN ?? 'http://127.0.0.1:' + port })
    .listen(port, '127.0.0.1', () => console.log('Bản tin Phố · http://127.0.0.1:' + port));
}
