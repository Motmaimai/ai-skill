import assert from 'node:assert/strict';
import test from 'node:test';
import { publicArticles } from './articles.mjs';
import { createNewsServer } from './server.mjs';

const clock = () => Date.parse('2025-03-15T02:00:00Z');

test('publication opens exactly at the scheduled UTC time', () => {
  const slug = 'thu-vien-mo-cua-cuoi-tuan';
  assert.equal(publicArticles(clock() - 1).some((item) => item.slug === slug), false);
  assert.equal(publicArticles(clock())[0].slug, slug);
});

test('public routes, metadata, crawl controls and unpublished articles', () => {
  const server = createNewsServer({ publicOrigin: 'https://news.example', clock });
  function request(url, method = 'GET') {
    const response = { status: 0, body: '' };
    server.emit('request', { url, method }, {
      writeHead(status) { response.status = status; },
      end(body = '') { response.body = body; },
    });
    return response;
  }

  const home = request('/');
  assert.equal(home.status, 200);
  assert.match(home.body, /Thư viện/u);

  const topic = request('/chuyen-muc/cong-nghe').body;
  assert.match(topic, /bản đồ dành riêng/u);
  assert.doesNotMatch(topic, /mở cửa vào cuối tuần/u);

  const article = request('/bai-viet/thu-vien-mo-cua-cuoi-tuan');
  const content = article.body;
  assert.equal(article.status, 200);
  assert.ok(content.includes('href="https://news.example/bai-viet/thu-vien-mo-cua-cuoi-tuan"'));
  assert.match(content, /NewsArticle/);

  const sitemap = request('/sitemap.xml').body;
  assert.ok(sitemap.includes('https://news.example/bai-viet/thu-vien-mo-cua-cuoi-tuan'));
  for (const slug of ['ban-nhap-khu-pho', 'bai-cho-duyet', 'lich-phat-hanh-moi']) {
    assert.equal(sitemap.includes(slug), false);
    const unpublished = request('/bai-viet/' + slug);
    assert.equal(unpublished.status, 404);
    assert.match(unpublished.body, /noindex/);
  }
  assert.match(request('/robots.txt').body, /https:\/\/news\.example\/sitemap\.xml/);
  const head = request('/', 'HEAD');
  assert.equal(head.status, 200);
  assert.equal(head.body, '');
  assert.equal(request('/', 'POST').status, 405);
});
