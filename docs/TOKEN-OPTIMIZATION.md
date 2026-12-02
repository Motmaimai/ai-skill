# Tối ưu context

Tìm symbol bằng `rg -n` trong thư mục liên quan. Với kết quả dài, bắt đầu từ tên file, số lượng và một số kết quả đại diện. Đọc phần triển khai chính và call sites cần thiết, rồi mở rộng theo bằng chứng. Bỏ qua `node_modules`, `vendor`, `.git`, `dist`, `build`, `coverage`, `storage/logs`, cache và file sinh tự động trừ khi có chủ đích.

`config/toolkit.json` đặt ngân sách khởi điểm theo workspace, mặc định 40 kết quả hoặc 12.288 byte. Chạy `sync.ps1` sau khi sửa để cập nhật hướng dẫn global. Đây là hướng dẫn cho agent; có thể tăng theo nhu cầu. Nếu Context Mode có sẵn, dùng xử lý và lọc output lớn trước khi đưa vào context. RTK phù hợp với tóm tắt lệnh đã hỗ trợ. Khi cần chi tiết lỗi, mở output gốc theo phạm vi và giữ mã thoát. Kiểm tra [quy trình benchmark](BENCHMARK.md) để đo bằng dữ liệu thực.

Khi tiếp tục sau compaction, lưu mục tiêu, file/dòng đã xác minh, quyết định, bước đã chạy và kiểm tra còn thiếu. Trước khi viết code mới, tìm service, helper, model, component, package và test tương ứng. Tập trung test trong vòng lặp, chạy hồi quy phù hợp trước khi chốt.
