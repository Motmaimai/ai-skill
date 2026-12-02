# Bản tin Phố

Mẫu chạy cục bộ của CCGR AI Skills. Cần Node.js 22 trở lên. Không cần tải thư viện.

```powershell
Set-Location D:\Projects\ai-skill\examples\news-site
npm.cmd test
npm.cmd start
```

Mở `http://127.0.0.1:3000`. Xem trang chủ, chọn chuyên mục, mở bài viết và kiểm tra `/sitemap.xml`. Dừng bằng Ctrl+C. Nếu cổng bận, đặt `$env:PORT = '3001'` trước khi chạy.

| Skill | Dấu vết trong mẫu |
| --- | --- |
| `project-detection` | Manifest và entry point xác định Node.js, ESM và lệnh test. |
| `website-blog` | Quy tắc công khai dùng chung cho danh sách, chi tiết và sitemap trong `articles.mjs`. |
| `website-seo` | Canonical, Open Graph, NewsArticle JSON-LD, robots, sitemap và 404 noindex trong `server.mjs`. |
| `website-uiux` | Bố cục responsive, điều hướng theo chuyên mục, focus bàn phím trong `style.css`. |
| `nodejs-development` | Server local, cấu hình URL và cổng, GET/HEAD, kiểm thử HTTP. |

## Áp dụng vào dự án riêng

1. Cài Skills một lần theo [hướng dẫn](../../docs/INSTALLATION.md).
2. Mở phiên Codex hoặc Claude Code mới tại thư mục dự án. Có thể mở ngay thư mục mẫu để làm bài tập.
3. Gửi [prompt mẫu](PROMPT.md) và yêu cầu agent đọc [brief](BRIEF.md). Khi dùng cho dự án riêng, thay brief bằng yêu cầu của bạn.

Dữ liệu trong demo là fixture. Workflow duyệt mới chỉ được biểu diễn bằng trạng thái. Demo chưa có admin, tài khoản hoặc nơi lưu dữ liệu khi chỉnh sửa.
