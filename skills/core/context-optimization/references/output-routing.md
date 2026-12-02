# Routing large output

- Logs, DB excerpts, JSON, build and tests: filter in Context Mode if registered. Keep exact error text, signal and exit status. Use redacted fixtures and a bounded query when inspecting data.
- CLI commands: use RTK manually if the command is supported. If a failure loses key detail, reopen the original output or rerun a safe, read-only command directly. Avoid replaying mutations.
- Source: search for paths and symbols, then open exact line ranges. Use Serena only when the active project and language backend match the task.
- Documentation: identify the version from the manifest first. Query focused official docs or resolve the specific library in Context7. Keep private source and data local.
- Fallback: use rg for path and symbol selection, then bounded native reads. Expand only when evidence is incomplete.
