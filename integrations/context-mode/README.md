# Context Mode

Xem `codex --version`, `claude --version`, `node --version`, Git Bash và trạng thái hiện tại qua `scripts/doctor.ps1`. Bản upstream đã đối chiếu yêu cầu Node 24.15.0 trở lên. Dùng plugin để tránh đăng ký một MCP thủ công trùng với plugin. Kiểm tra `codex mcp list`, `claude plugin list` và `/mcp` trong phiên trước khi thêm.

| Client | Thiết lập | Cập nhật | Gỡ |
| --- | --- | --- | --- |
| Claude Code | `claude plugin marketplace add mksglu/context-mode`, rồi `claude plugin install context-mode@context-mode` | `claude plugin update context-mode@context-mode` | `claude plugin marketplace remove context-mode` |
| Codex | `codex plugin marketplace add mksglu/context-mode` rồi `codex plugin add context-mode@context-mode`. Cài CLI upstream bằng `npm i -g context-mode` rồi `context-mode setup --agents codex` theo guide hiện hành. | `codex plugin marketplace upgrade context-mode` và kiểm tra phiên bản CLI đi kèm | `context-mode setup --remove --agents codex` cho hook. Gỡ plugin bằng `codex plugin remove context-mode@context-mode` nếu vẫn còn trong client. |

Upstream đã kiểm tra hook với Codex 0.164.0 và Claude Code 2.1.309. Chạy `context-mode doctor` nếu có CLI, hoặc `/ctx-doctor` theo hướng dẫn phiên bản. Xem và tin cậy đúng hook trong `/hooks`. Đối chiếu metadata MCP rồi sử dụng `ctx_execute` cho log, JSON, build, test hoặc database. Dùng `ctx_index` và `ctx_search` cho tài liệu và lịch sử dài khi thích hợp. Kiểm tra nguồn chính xác trước khi chỉnh sửa. Nếu chưa có plugin, dùng `rg`, đọc theo dòng và giữ lỗi/mã thoát. Ưu tiên dùng RTK thủ công khi Context Mode đã có hook.

[Setup chính thức](https://contextmode.ai/docs/engine/install) · [Doctor](https://contextmode.ai/docs/engine/doctor) · [Tool reference](https://contextmode.ai/docs/engine/tools)
