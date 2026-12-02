# Tương thích

Đối chiếu các tài liệu và release công khai ngày 02/12/2026. Phiên bản dưới đây là mốc đã tra cứu. Dùng lệnh trợ giúp của bản cài thực tế để xác nhận tính năng tùy chọn trước khi bật.

| Thành phần | Mốc tra cứu | Yêu cầu và giới hạn |
| --- | --- | --- |
| Agent Skills | Đặc tả hiện hành | `SKILL.md` và YAML `name`, `description`. Đặc tả còn có `license`, `compatibility`, `metadata` và `allowed-tools` thử nghiệm. Toolkit chọn hai trường bắt buộc để dùng chung. [Đặc tả](https://agentskills.io/specification) |
| Codex CLI | [0.173.0](https://github.com/openai/codex/releases/tag/rust-v0.173.0) | Personal Skills tại `~/.agents/skills`, gọi `$skill-name` hoặc chọn `/skills`, tự nạp theo mô tả. Codex có thể hiển thị cả hai Skill trùng tên. [Skills](https://learn.chatgpt.com/docs/build-skills) |
| Claude Code | [2.1.334](https://github.com/anthropics/claude-code/releases/tag/v2.1.334) | Personal Skills tại `~/.claude/skills`, gọi `/skill-name`, tự nạp theo mô tả. Cùng tên thì personal ưu tiên hơn project. Một số trường frontmatter riêng gồm `disable-model-invocation`, `context` và `hooks`. [Skills](https://code.claude.com/docs/en/skills) |
| Context Mode | [2.2.4](https://github.com/mksglu/context-mode/releases/tag/v2.2.4) | Node ≥24.15.0, Git Bash trên Windows, CLI có các lệnh plugin tương ứng. [Package](https://raw.githubusercontent.com/mksglu/context-mode/main/package.json), [Setup](https://contextmode.ai/docs/engine/install) |
| RTK | [1.3.0](https://github.com/rtk-ai/rtk/releases/tag/v1.3.0) | Binary Windows qua WinGet hoặc release, dùng thủ công trong cả hai CLI. Hook phụ thuộc lệnh `rtk init` và hỗ trợ hook của client. [README](https://github.com/rtk-ai/rtk) |
| Context7 | [4.9.2](https://www.npmjs.com/package/%40upstash/context7-mcp) | HTTP dùng client MCP qua mạng. Package stdio cần Node ≥20.18.1. [Context7](https://github.com/upstash/context7) |
| Serena | [2.1.0](https://github.com/oraios/serena/releases/tag/v2.1.0) | Dùng môi trường Python được hướng dẫn upstream, ví dụ 3.13 với uvx. Hỗ trợ ngôn ngữ phụ thuộc language server. [Running Serena](https://oraios.github.io/serena/02-usage/020_running.html) |
| ripgrep | [16.0.0](https://github.com/BurntSushi/ripgrep/releases/tag/16.0.0) | Binary Windows, tự tôn trọng ignore rules mặc định. Toolkit không đặt ngưỡng phiên bản riêng. [README](https://github.com/BurntSushi/ripgrep) |

## Hướng dẫn, MCP và hooks

- Codex đọc hướng dẫn user từ `$CODEX_HOME/AGENTS.md` khi không có `AGENTS.override.md` ưu tiên. MCP có thể đăng ký bằng `codex mcp add` và lưu bằng `[mcp_servers.<name>]` trong config TOML. Hooks khai báo trong `hooks.json` hoặc TOML, và hook người dùng phải được xét duyệt ở `/hooks`. [AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md), [MCP](https://learn.chatgpt.com/docs/extend/mcp?surface=cli), [Hooks](https://learn.chatgpt.com/docs/hooks)
- Claude Code đọc `~/.claude/CLAUDE.md`. MCP dùng user scope với `claude mcp add --scope user` hoặc project scope với `.mcp.json`. Hooks đặt trong phần `hooks` của `settings.json` hoặc plugin và được xem ở `/hooks`. [Memory](https://code.claude.com/docs/en/memory), [MCP](https://code.claude.com/docs/en/mcp), [Hooks](https://code.claude.com/docs/en/hooks)
- Claude Code hỗ trợ Windows 10 1809+ hoặc Windows Server 2019+. Dùng PowerShell cùng binary Windows, hoặc một môi trường WSL riêng với đường dẫn home riêng cho từng môi trường. [Claude Setup](https://code.claude.com/docs/en/setup), [Codex Windows](https://developers.openai.com/codex/windows)
- Các trang Skills hiện hành không nêu phiên bản CLI tối thiểu chung cho tập tính năng của toolkit. Tương thích được xác định qua thư mục discovery, các lệnh trợ giúp và smoke test tại phiên thực tế. Windows PowerShell 5.1 đã chạy kiểm thử; PowerShell 7 là mục tiêu tương thích. Toolkit nhắm tới phiên local. Discovery và hooks cho cloud cần cấu hình riêng.
