# Context7

Chỉ bật khi cần tra cứu API theo phiên bản. Kiểm tra server hiện tại qua `codex mcp list` hoặc `claude mcp list`. Sử dụng HTTP endpoint `https://mcp.context7.com/mcp` và credential do tài khoản cung cấp. Codex hỗ trợ tham chiếu biến môi trường, ví dụ `codex mcp add context7 --url https://mcp.context7.com/mcp --bearer-token-env-var CONTEXT7_API_KEY`. Với Claude Code dùng cấu hình HTTP theo hướng dẫn upstream và kiểm tra scope. Gỡ đăng ký theo đúng scope/CLI đã dùng.

Trong phiên, kiểm tra metadata bằng `/mcp`, xác định đúng library ID và pin phiên bản theo manifest. Gửi câu hỏi tập trung, tránh gửi code hoặc credential. Nếu thiếu quyền hay mạng, tra docs nhà cung cấp trực tiếp.

[Context7](https://github.com/upstash/context7) · [Codex MCP](https://learn.chatgpt.com/docs/extend/mcp?surface=cli) · [Claude MCP](https://code.claude.com/docs/en/mcp)
