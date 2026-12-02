# Sử dụng

1. Chỉ rõ hành vi muốn thay đổi, hệ thống liên quan và cách kiểm chứng.
2. Để agent đọc manifest và entry point, rồi nạp Skill phù hợp. Dùng tên gọi rõ ràng khi cần chủ động chọn Skill.
3. Chạy kiểm thử tập trung trong vòng lặp, sau đó kiểm tra hồi quy theo phạm vi.

```powershell
.\scripts\detect-project.ps1 -ProjectRoot .
.\scripts\profile.ps1 -Name ecommerce
.\scripts\profile.ps1 -Name my-profile -ProfileFile .\my-profiles.json
```

| Profile | Dùng khi |
| --- | --- |
| website-basic | Website công khai với SEO, Blog, Settings, Media, Contact và Security |
| website-business | Website cơ bản có analytics, thông báo và quản lý người dùng |
| ecommerce | Website business có danh mục, đơn hàng, thanh toán và nhật ký giao dịch |
| internal-system | Ứng dụng nội bộ với phân quyền, activity log, hiệu năng và kiểm thử |
| api-only | API với auth, validation, rate limit, tài liệu và kiểm thử |

Có thể mở rộng `config/profiles.json` hoặc đưa một file riêng chứa profile và các profile cha. Mỗi profile có `skills`, tùy chọn `extends` và `checklist`. Khi giao việc ở một checkout khác, có thể trỏ agent tới repo toolkit để đọc profile. Với dự án public mới, chọn profile gần nhất rồi bỏ module ngoài phạm vi. Với desktop, ERP hoặc MES, bắt đầu từ domain và quyền hạn. Dùng [mẫu memory](../templates/project-memory.md) cho kiến thức dự án đã xác minh.
