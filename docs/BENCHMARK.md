# Benchmark output

```powershell
python scripts/benchmark.py
python scripts/benchmark.py --with-rtk
```

Workload tạo 3.000 dòng log ASCII với 12 sự kiện ERROR. Mọi biến thể phải tìm đúng 12 ID. `raw-file` trả toàn bộ file, `selective-file` lọc khi đọc, `native-rg` chạy tìm kiếm trực tiếp, và `rtk-rg` chạy `rtk rg`. Mặc định đo trung vị năm lần, bao gồm khởi động tiến trình khi có. Báo cáo gồm số byte stdout/stderr và khoảng dao động. RTK dùng database tạm qua `RTK_DB_PATH`.

## Kết quả trên máy thử nghiệm

Windows, ripgrep 15.2.0 và RTK 1.2.0. Bốn biến thể đã chạy đều tìm đúng 12 ID.

| Biến thể | Byte stdout | Trung vị thời gian |
| --- | ---: | ---: |
| Đọc toàn file | 122.880 | 0,174 ms |
| Đọc có lọc | 372 | 0,706 ms |
| ripgrep | 372 | 12,328 ms |
| RTK với ripgrep | 372 | 84,185 ms |
| Context Mode | Chưa đo | Chưa đo |

Đọc có lọc giảm 99,7% byte stdout so với đọc toàn file trong workload này. RTK và ripgrep trả cùng số byte stdout. RTK có 0–78 byte stderr mỗi lượt. Số liệu `rtk gain` được lưu riêng trong output benchmark. Báo cáo Context Mode chưa có vì máy thử thiếu plugin và Node đủ phiên bản.

## Context Mode

1. Tạo cùng fixture bằng `python scripts/benchmark.py --write-fixture .ccgr-benchmark.log` trong môi trường thử nghiệm.
2. Gọi `ctx_execute` theo metadata của phiên, với `language: javascript`, `file` trỏ đến fixture, và code `const fs = await import("node:fs"); console.log(fs.readFileSync(process.env.CTX_FILE, "utf8").split(/\r?\n/).filter(line => line.includes("CCGR_ERROR_")).join("\n"));`.
3. Lưu nguyên văn phần kết quả tool gửi vào context, giữ newline, và ghi thời gian call từ client nếu có. Nhập bằng `python scripts/benchmark.py --context-output <reply.txt> --context-ms <milliseconds>`. Có thể bỏ tham số thời gian nếu client không ghi.
4. Dọn fixture sau khi kiểm tra. Chỉ dùng dữ liệu tổng hợp.

Output bytes là phép đo trực tiếp. Cột tokens ước lượng dùng byte chia bốn. Muốn đo token thực tế, lấy số liệu từ client/provider cho cùng phiên bản model, điều kiện caching và phần context. Hiện chưa có phép đo token thực tế.
