# Phát triển Skill

Tạo `skills/<group>/<name>/SKILL.md`, tên thư mục và `name` giống nhau. Dùng chữ thường ASCII, số và dấu gạch ngang, tối đa 64 ký tự. Validator dùng tập YAML portable của repo gồm `name` và `description` dạng chuỗi có dấu ngoặc kép, theo đúng thứ tự. Mô tả nên xác định hành vi và điều kiện kích hoạt.

Ở phần thân, nêu phạm vi, tiền điều kiện, quy trình triển khai, tiêu chí kỹ thuật, bảo mật, hiệu năng và xác minh. Giữ ngắn, đưa nội dung sâu vào `references/`. Đường dẫn từ SKILL.md tới tài nguyên phải nằm trong cùng thư mục Skill để cài độc lập. Tạo `scripts/`, `templates/` hoặc `assets/` khi có tài nguyên thực tế.

Chạy `.\scripts\validate-skills.ps1` và `tests\run.ps1`, sau đó chạy `sync.ps1 -DryRun` trước khi đồng bộ. Kiểm tra bằng một prompt nên kích hoạt Skill và một prompt gần chủ đề nhưng ngoài phạm vi.
