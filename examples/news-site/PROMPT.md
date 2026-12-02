# Prompt mẫu cho dự án mới

Đọc `BRIEF.md` để lấy thiết kế, nghiệp vụ và phạm vi. Dùng `project-detection` để đọc manifest và entry point, sau đó dùng `website-blog` cho quy tắc xuất bản, `website-seo` cho canonical, metadata và sitemap, `website-uiux` cho layout và khả năng dùng bàn phím. Áp dụng `nodejs-development` nếu manifest xác nhận Node.js.

Triển khai trang tin theo brief. Viết kiểm thử cho thời điểm xuất bản và xác nhận nháp, bài chờ duyệt, bài chưa tới giờ đều trả 404 và vắng mặt trong sitemap. Chạy lệnh kiểm thử rồi báo phần còn thiếu.

Trong Codex, có thể thêm `$website-blog` và `$website-seo` vào prompt để gọi đích danh. Trong Claude Code có thể gọi `/website-blog` hoặc `/website-seo` trong phiên rồi gửi brief.

## Bài tập trên mẫu đã có

> Đọc BRIEF.md. Dùng website-blog để thêm bộ lọc theo tác giả trên trang chủ. Bộ lọc chỉ nhận tác giả của bài công khai và phải giữ đúng thứ tự tin mới. Giữ nguyên canonical của trang chủ khi có bộ lọc. Bổ sung kiểm thử và chạy npm.cmd test.
