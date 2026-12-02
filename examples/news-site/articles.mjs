export const topics = {
  'do-thi': 'Đô thị',
  'cong-nghe': 'Công nghệ',
  'doi-song': 'Đời sống',
};

export const articles = [
  {
    slug: 'thu-vien-mo-cua-cuoi-tuan',
    title: 'Thư viện khu phố mở cửa vào cuối tuần',
    topic: 'do-thi',
    summary: 'Buổi đọc sách sáng thứ Bảy dành cho cả gia đình sẽ diễn ra trong không gian mới.',
    body: 'Thư viện bổ sung một góc đọc cho trẻ em và kéo dài giờ mở cửa vào thứ Bảy. Bạn đọc có thể mang thẻ thư viện để mượn sách tại quầy.',
    author: 'Minh An',
    status: 'published',
    publishAt: '2025-03-15T02:00:00Z',
  },
  {
    slug: 'ban-do-cho-xe-dap',
    title: 'Một bản đồ dành riêng cho người đi xe đạp',
    topic: 'cong-nghe',
    summary: 'Bản đồ thử nghiệm ghi nhận các tuyến đường ít xe và điểm gửi xe trong khu phố.',
    body: 'Người đi xe có thể xem tuyến ngắn và báo các đoạn đường cần chú ý. Nhóm phát triển ưu tiên các lối đi đã được cộng đồng kiểm tra.',
    author: 'Thanh Hà',
    status: 'published',
    publishAt: '2025-03-14T02:00:00Z',
  },
  {
    slug: 'buoi-sang-o-cho-phien',
    title: 'Một buổi sáng ở chợ phiên',
    topic: 'doi-song',
    summary: 'Những gian hàng nhỏ mang theo rau theo mùa, đồ thủ công và các món ăn sáng.',
    body: 'Chợ họp vào sáng Chủ nhật. Mỗi gian hàng có bảng tên người bán và nguồn gốc sản phẩm để khách dễ hỏi thêm.',
    author: 'Hoài Linh',
    status: 'published',
    publishAt: '2025-03-13T02:00:00Z',
  },
  {
    slug: 'ban-nhap-khu-pho',
    title: 'Bản nháp về khu phố',
    topic: 'do-thi',
    status: 'draft',
  },
  {
    slug: 'bai-cho-duyet',
    title: 'Bài đang chờ duyệt',
    topic: 'doi-song',
    status: 'review',
  },
  {
    slug: 'lich-phat-hanh-moi',
    title: 'Lịch phát hành mới',
    topic: 'cong-nghe',
    status: 'published',
    publishAt: '2099-01-01T00:00:00Z',
  },
];

export function publicArticles(now = Date.now()) {
  return articles
    .filter((article) => article.status === 'published' && Date.parse(article.publishAt) <= now)
    .sort((a, b) => Date.parse(b.publishAt) - Date.parse(a.publishAt));
}
