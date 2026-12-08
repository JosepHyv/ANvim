# AGENTS.md

## Project

Anvim is a public, minimalist Neovim 0.12+ configuration written in Lua.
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

Target Neovim 0.12+ only, as a rolling release. Prefer `vim.lsp.config` and
`vim.lsp.enable`; do not add compatibility branches for older Neovim versions.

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
- Neovim 0.12 creates the `gr*` family (`gra`, `gri`, `grn`, `grr`, `grt`,
  `grx`), `gO` and insert `<C-s>` globally. Use them instead of writing our
  own, and never map a key that is a prefix of them.

## Core plugins

- lazy.nvim is the only plugin manager and is bootstrapped in `config/lazy.lua`.
- Mason installs external LSP servers, formatters, and linters. It does not
  configure them; do not lazy-load `mason.nvim`. The install list lives in
  `mason-tool-installer.nvim`'s `ensure_installed`.
- `folke/snacks.nvim` provides the picker. Approved modules: `picker`, `git`
  (lazygit) and `notifier`. Do not enable other modules or copy LazyVim's full
  Snacks setup.
- `stevearc/oil.nvim` is the file explorer. netrw stays disabled.
- `nvim-mini/mini.icons` is the only icon provider and mocks
  `nvim-web-devicons` for plugins that require it.
- Colorschemes are plain lazy.nvim specs. Switch them with the Snacks picker;
  the choice persists in `stdpath("state")`.
- `ripgrep` is required for content search in the picker.

Do not add a plugin only because LazyVim or NvChad includes it.

## Language servers

Enable with `vim.lsp.config` and `vim.lsp.enable`. Per-server settings live in
`after/lsp/<name>.lua`.

- `html`, `ts_ls`, `lua_ls` — web and Neovim config
- `gopls`, `clangd`, `rust_analyzer` — backend
- `ruff` — Python, the native `ruff server`; do not use `ruff_lsp`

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

## Working with agents

Adapted from Takuya Matsuyama's agentic Neovim workflow.

- A plan in `docs/plans/` is a spec. It states what is wanted and why, not how.
  The agent works out the Lua.
- `docs/plans/` is git-ignored by design: it is development material. Never
  commit it, never reference it from shipped files.
- Implement only the step the user names. Add nothing beyond it.
- Check your work lightly:
  - `nvim --headless +qa` exits without errors.
  - `:verbose map <key>` lists a mapping that was just added.
- Do not scaffold test projects, install plugins to experiment, or drive the
  UI. The user verifies behavior by restarting Neovim.
- One step per commit, so the diff stays reviewable.

## Verification

Run an actual Neovim smoke test after configuration changes. Do not treat Lua
syntax alone as verification. These commands work:

```sh
root="${TMPDIR:-/tmp}/anvim-smoke"
mkdir -p "$root"/{config,data,state,cache}
ln -sfn "$PWD" "$root/config/nvim"
export XDG_CONFIG_HOME="$root/config" XDG_DATA_HOME="$root/data" \
  XDG_STATE_HOME="$root/state" XDG_CACHE_HOME="$root/cache"

nvim --headless +qa
nvim --headless "+lua print(vim.g.colors_name)" +qa
nvim --headless "+lua print(vim.inspect(vim.lsp.config.lua_ls.cmd))" +qa
```

The isolated directories keep the smoke test away from a real
`~/.local/share/nvim`. Some mappings are visual-only or buffer-local, so check
them with `:verbose map <key>` and `:verbose vmap <key>` in the right mode.
