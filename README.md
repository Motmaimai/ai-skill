# CCGR AI Skills

Bộ công cụ phát triển dùng chung cho Codex và Claude Code trên Windows, gồm 39 Agent Skills, 5 profile, PowerShell installer có rollback và các công cụ phát hiện stack, chẩn đoán, đo output.

## 1. Cài Skills một lần

Mở PowerShell tại thư mục `ai-skill`. Ví dụ dưới đây cài cho Codex sau khi xem trước đường dẫn đích.

```powershell
Set-Location D:\Projects\ai-skill
.\scripts\validate-skills.ps1
.\scripts\doctor.ps1
.\scripts\install.ps1 -Platform Codex -DryRun
.\scripts\install.ps1 -Platform Codex
```

Đổi `Codex` thành `Claude` nếu dùng Claude Code, hoặc `All` nếu dùng cả hai. Sau khi cài, mở phiên agent mới tại thư mục dự án. Skills được dùng chung từ cấu hình global nên bạn không cần copy repo `ai-skill` vào mỗi dự án.

## 2. Chạy dự án mẫu Bản tin Phố

Mẫu cần Node.js 22 trở lên và chạy trực tiếp, không cần `npm install`.

```powershell
Set-Location D:\Projects\ai-skill\examples\news-site
npm.cmd test
npm.cmd start
```

Mở [Bản tin Phố](http://127.0.0.1:3000) để xem trang chủ, chuyên mục và chi tiết bài viết. Mở [sitemap](http://127.0.0.1:3000/sitemap.xml) để kiểm tra các URL công khai. Bản nháp, bài chờ duyệt và bài chưa tới giờ đăng đều vắng mặt. Mẫu minh họa quy tắc xuất bản bằng dữ liệu có sẵn. Quản trị, tài khoản và cơ sở dữ liệu nằm ngoài phạm vi demo. Dừng server bằng Ctrl+C. [Hướng dẫn dự án mẫu](examples/news-site/README.md)

## 3. Thử giao việc cho agent

Mở Codex tại `examples/news-site` và gửi prompt sau.

> Đọc `BRIEF.md` để hiểu giao diện và quy tắc xuất bản. Dùng `$website-blog` để thêm bộ lọc theo tác giả trên trang chủ. Chỉ hiển thị tác giả có bài công khai. Giữ thứ tự tin mới và canonical của trang chủ. Bổ sung kiểm thử rồi chạy `npm.cmd test`.

Trong Claude Code, gọi `/website-blog` rồi gửi cùng yêu cầu. Trong mẫu, `website-blog` hướng dẫn quy tắc công khai bài viết, `website-seo` hướng dẫn canonical và sitemap, còn `website-uiux` hướng dẫn bố cục responsive và điều hướng bằng bàn phím. [Brief mẫu](examples/news-site/BRIEF.md) · [Prompt mẫu](examples/news-site/PROMPT.md)

## Áp dụng vào dự án riêng

Mở agent ở thư mục dự án và gửi prompt thiết kế, nghiệp vụ của bạn như bình thường. Nếu muốn dùng lại qua nhiều phiên, lưu yêu cầu trong `BRIEF.md` hoặc các file dự án như `docs/design.md` và `docs/business-rules.md`, rồi trỏ agent tới các file đó. Brief quyết định sản phẩm cần làm. Skills hướng dẫn cách triển khai và kiểm chứng.

Từ thư mục toolkit, dùng `.\scripts\detect-project.ps1 -ProjectRoot <path>` để xem dấu hiệu về stack hoặc `.\scripts\profile.ps1 -Name website-basic` để xem các module gợi ý cho website mới. Chọn module theo phạm vi của brief.

## Cấu trúc và tài liệu

| Thư mục | Nội dung |
| --- | --- |
| `skills/` | 6 core, 8 website, 10 development, 7 integration, 8 quality |
| `platforms/` | Hướng dẫn global cho Codex và Claude Code |
| `config/`, `templates/` | Profile, ngưỡng output và mẫu project memory |
| `scripts/`, `tests/` | Cài đặt, chẩn đoán, benchmark và kiểm thử sandbox |
| `integrations/` | Setup, xác minh và gỡ tùy chọn |
| `examples/news-site/` | Website tin tức mẫu, brief và prompt thực hành |

- [Cài đặt và rollback](docs/INSTALLATION.md)
- [Sử dụng và profile](docs/USAGE.md)
- [Tương thích](docs/COMPATIBILITY.md)
- [Phát triển Skill](docs/SKILL-DEVELOPMENT.md)
- [Tối ưu context](docs/TOKEN-OPTIMIZATION.md)
- [Xử lý sự cố](docs/TROUBLESHOOTING.md)
- [Bảo mật](docs/SECURITY.md)
- [Benchmark](docs/BENCHMARK.md)
- [Dự án mẫu website tin tức và prompt thực hành](examples/news-site/README.md)
