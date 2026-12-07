# AGENTS.md

## Project

Anvim is a public, minimalist Neovim 0.11+ configuration written in Lua.
Follow KISS: prefer native Neovim APIs and the smallest understandable change.

LazyVim and NvChad are UX references only. Anvim is not a distribution and must
not depend on either at runtime.

The promotional website belongs in a separate repository. Do not add web
frameworks or site assets here.

## Architecture

- `init.lua` only orchestrates startup.
- `lua/config/options.lua` owns native options and leader keys.
- `lua/config/keymaps.lua` owns global keymaps.
- `lua/config/autocmds.lua` owns native autocommands.
- `lua/config/lazy.lua` bootstraps lazy.nvim and imports `plugins`.
- `lua/plugins/*.lua` contains lazy.nvim specs grouped by capability.

Load options and leader keys before lazy.nvim.

Keep plugin setup in its spec. Prefer `opts` over a custom `config` function.

Target Neovim 0.11+ only. Prefer `vim.lsp.config` and `vim.lsp.enable`; do not
add compatibility branches for older Neovim versions.

Do not add wrappers, utility modules, or plugins without a concrete need.

## Keymaps

- `config/keymaps.lua` is only for global mappings that do not depend on a
  plugin.
- Declare plugin-owned mappings in the `keys` field of the owning lazy.nvim
  spec. Do not create separate per-plugin keymap files or require plugins from
  `config/keymaps.lua`.
- Every custom mapping must include `desc`. Specify `mode` when it is not
  normal mode and use buffer-local mappings for LSP or filetype-specific
  behavior.
- Create custom LSP mappings on `LspAttach` in the LSP configuration, never
  as unconditional global mappings.
- Keep `keys` declarative. Move non-trivial callback logic to a named function
  in the same capability module instead of embedding it in a long keymap.
- Use consistent `<leader>` namespaces by capability and check for collisions
  before adding mappings. Override built-in Neovim mappings only deliberately.

## Core plugins

- lazy.nvim is the only plugin manager and is bootstrapped in `config/lazy.lua`.
- Mason installs external LSP servers, formatters, and linters. It does not
  configure them; do not lazy-load `mason.nvim`.
- `folke/snacks.nvim` provides the picker. Enable only explicitly approved
  Snacks modules; do not copy LazyVim's full Snacks setup.
- `ripgrep` is required for content search in the picker.

Do not add a plugin only because LazyVim or NvChad includes it.

## Agent tools

CodeGraph and Engram are development-only tools. Anvim must remain usable
without them.

If `.codegraph/` exists, use `codegraph_explore` before reading or editing
indexed code. The MCP watcher normally synchronizes changes automatically. Run
`codegraph sync` only when the watcher is disabled or `codegraph status` reports
pending or stale files. Do not initialize CodeGraph automatically.

Keep Engram memory local through MCP. Use `mem_save` after durable decisions,
fixes, configuration changes, or discoveries, and `mem_session_summary` before
closing a session. Do not run `engram sync` after changes or commit `.engram/`
to this public repository.

## Verification

Run an actual Neovim smoke test after configuration changes. Do not treat Lua
syntax alone as verification. When headless or format-check commands are added,
record the exact working commands here.
