# Neovim dotfiles

A macOS Neovim setup with Solarized Osaka Vivid, keyboard-first project navigation, and Git review. Pi runs in a separate Herdr pane (or tmux pane); Neovim does not launch the agent, send prompts, stage changes, or resolve conflicts automatically.

## Setup

- Neovim **0.12 or newer**, Git, `fzf`, and `rg`. `fd` is useful for file discovery; a Nerd Font supplies UI icons.
- Parser installation needs `tree-sitter` CLI **0.26.1+**, `curl`, `tar`, and a C compiler. `g++` is needed only for the single-file C++ runner.
- On this machine, the dotfiles worktree is `~/.config`, and this directory is `~/.config/nvim`. For a separate checkout, point `~/.config/nvim` at its `nvim/` directory only after backing up any existing config. Launching Neovim for the first time can bootstrap lazy.nvim and install missing plugins.
- Run `:MasonToolsInstall` to install LuaLS and StyLua explicitly. LuaLS is the only enabled language server. Install isort and Black, rustfmt, or prettierd/Prettier separately if you format those languages.
- On a new machine, run `:CodeDiff install` to download the native diff library matching the pinned release. Opening a review doesn’t download binaries. Lazygit is optional and must be on `PATH` to use `:Lazygit`.
- Install the configured parsers explicitly:

  ```vim
  :TSInstall c elixir heex html javascript lua php query sql toml typescript vim vimdoc yaml
  ```

  Run `:TSUpdate` after intentionally changing the nvim-treesitter revision. No parser installation runs during editor startup.

## Layout

```text
nvim/
├── .gitignore
├── README.md
├── init.lua
├── lazy-lock.json
├── lua/
│   ├── config/
│   │   ├── commands.lua
│   │   ├── keymaps.lua
│   │   ├── lazy.lua
│   │   └── options.lua
│   └── plugins/
│       ├── alpha.lua
│       ├── blink-cmp.lua
│       ├── bufferline.lua
│       ├── codediff.lua
│       ├── colorscheme.lua
│       ├── conform.lua
│       ├── dropbar.lua
│       ├── fzflua.lua
│       ├── gitsigns.lua
│       ├── indent-blankline.lua
│       ├── lsp.lua
│       ├── ministatusline.lua
│       ├── neotree.lua
│       ├── oil.lua
│       ├── sleuth-vim.lua
│       └── tree-sitter.lua
└── plugin/
    ├── copy-context.lua
    └── external-reload.lua
```

`lua/config/` owns editor settings and global mappings. Plugin-owned mappings are defined near their specs; `plugin/` contains native runtime scripts that need no plugin-manager import. The dotfiles root `AGENTS.md` documents Pi’s editing, testing, and Git workflow.

| Area | Plugins |
| --- | --- |
| Management | lazy.nvim manages plugin specs and pins; Mason and Mason Tool Installer provision tools on demand. |
| UI | Solarized Osaka Vivid (VS Code Dark fallback), Alpha cat dashboard, Bufferline (shown when multiple buffers are listed), mini.statusline, Dropbar breadcrumbs, and indent-blankline. mini.icons and nvim-web-devicons provide icons. |
| Navigation | Neo-tree is the on-demand sidebar; Oil handles directory buffers and edits directory entries like text. fzf-lua searches files, buffers, Git changes, and diagnostics, and handles selection prompts. |
| Coding | Native LSP with nvim-lspconfig server definitions, Fidget progress, Blink completion with friendly-snippets, Conform formatting, nvim-treesitter, and vim-sleuth indentation detection. |
| Git | Gitsigns for gutter indicators and per-file review; CodeDiff for on-demand repository-wide, staged, and revision comparisons. |

## Keys

**Leader is Space.** Use `Space fk` to search mappings.

| Keys | Action |
| --- | --- |
| `Space e`, `-` | Toggle Neo-tree; open the parent directory in floating Oil. Neo-tree does not expand folders as you switch buffers: use `:Neotree reveal` to locate the current file. `node_modules`, `dist`, and `build` are hidden by default; press `H` in the sidebar to show filtered items. |
| `Space ff`, `Space fg`, `Space fc` | Find files, grep text, or find Neovim config files. File and text search start from the current working directory and skip `node_modules`, `dist`, and `build`. |
| `Space fh`, `Space fk` | Search help and keymaps. |
| `gd`, `grr`, `gI`, `gD`, `K` | Definition, references, implementation, declaration, and hover when supported. |
| `Space D`, `Space ds`, `Space ws` | Type definition, document symbols, and workspace symbols. |
| `Space cn`, `Space ca`, `Space th` | Rename, code actions, and buffer-local inlay hints when supported. |
| `gl`, `Space dd`, `Space dw` | Diagnostic float, current-buffer diagnostics, and diagnostics received across buffers. The last picker does not lint unopened files. |
| `Space cf`, `Space tf` | Format manually, or toggle format-on-save for this buffer. Manual formatting still works when the toggle is off. |
| `Ctrl-y` | Accept Blink completion. `Ctrl-Space` shows suggestions or opens their documentation. |
| `Space cr` | Check the current file for external changes. |
| `Space yf`, `Space yl`, visual `Space yc` | Copy a path, `path:line`, or selected code with path and line range. |
| `Space gs`, `]h`, `[h`, `Space gh`, `Space gd` | Find changed files, navigate hunks, preview a hunk, or open a side-by-side comparison with `HEAD`. |
| `Space gr`, `Space gR`, `Space gg` | Open CodeDiff for the repository or only staged changes; open optional Lazygit in a terminal tab at the current worktree root. |
| `Space r` | Build and run a saved, single-file C++ program in a terminal split. The runner puts the executable in a temporary location. |
| `Space ch`, `Space lc` | Change Neovim’s working directory to home or the configured LeetCode folder. |
| `Space l`, `Space m` | Open Lazy or Mason. |

## Pi and review workflow

1. Open a project in Herdr and run Neovim and Pi in adjacent panes at the same worktree root. With Herdr defaults, press `Ctrl-b` then `h/j/k/l` to focus a pane, or `Ctrl-b` then `Tab` to cycle. In tmux, use the configured `Ctrl-a` then `h/j/k/l` or `o`. Neither workflow needs a Neovim pane-navigation plugin.
2. Copy context with `Space yf`, `Space yl`, or visual `Space yc` and paste it into Pi. Paths are relative to the file’s Git root, or to the current directory outside Git when possible. These mappings write to the system clipboard; they do not send anything automatically.
3. When Pi edits a file, Neovim checks on focus return, buffer entry, or a pause in Normal mode. The idle check is not a periodic watcher and skips buffers with unsaved edits. Use `Space cr` to check the current file immediately. If both the buffer and its file have changed, Neovim warns rather than replacing your edits. A renamed or deleted path keeps its old buffer text; use `Space gs` to locate its replacement.
4. Use `Space gr` to review the repository in CodeDiff, `Space gR` for staged changes, or `:CodeDiff <base> HEAD` to compare committed revisions. Use `]c` / `[c` for hunks, `]f` / `[f` for files, `R` in the review explorer to refresh after external edits, and `q` to close. Stage, unstage, and discard shortcuts are disabled in the review UI. For a quick file list use `Space gs`; use `Space gd` to compare the current buffer (including unsaved edits) against a read-only copy of `HEAD`, then `:close` to close the comparison split.
5. For separate views of disk changes, `git diff` shows unstaged changes and `git diff --cached` shows staged changes. Use `git diff --name-only --diff-filter=U` to find unresolved files. In an unmerged file, `:Gitsigns diffthis vertical=true` opens the index’s two conflict sides alongside your working buffer. Inspect them with `]c` and `[c`, and use `:diffget {buffer}` only from the working buffer when you intend to take a hunk. Verify the result before explicitly staging that file. Don’t use the base-less Gitsigns diff on a normal file for read-only review: the index-side buffer is editable.

### Parallel Pi sessions

Use one branch and worktree per independent task. In Herdr, press `Ctrl-b` then `Shift-g` to create a worktree workspace. Alternatively, from the project root run `git worktree add -b agent/task-a ../project-task-a HEAD`, then open that checkout with `herdr worktree open --path ../project-task-a`. Run Pi and Neovim in the same checkout so context paths and Git diffs agree. Review the branch before integrating it, and confirm the worktree is clean before removing it.

## Maintenance and troubleshooting

- Solarized Osaka leaves the editor and sidebar backgrounds transparent so Ghostty controls opacity. Floating windows keep a solid dark background for contrast. Use `:colorscheme vscode` to switch to the fallback for the current session.
- Check updates intentionally with `:Lazy check`; review the target plugin and its lockfile diff before updating it. Use `:Lazy profile` and `nvim --startuptime` for performance investigations. Don’t regenerate a dirty lockfile just to remove unused pins.
- Use `:checkhealth vim.lsp`, `:Mason`, and `:messages` if LuaLS doesn’t attach. Mason installs executables; the Neovim config decides which servers run.
- Use `:checkhealth nvim-treesitter` for syntax or parser issues. Parser maintenance uses Neovim’s `site` directory under `stdpath('data')`; verify runtime priority before touching duplicate parser caches.
- Insert-mode soft tabs follow the buffer’s `shiftwidth`; use `:verbose setlocal shiftwidth? softtabstop?` to see what set them. Use `:ConformInfo` to see available formatters. For project-wide compiler or linter output, configure the project’s `makeprg` and `errorformat`, run `:make`, then inspect `:copen`. The LSP diagnostics picker shows reported diagnostics; it does not scan unopened files.
- For an unexpected paste result, check `:checkhealth vim.provider` and verify the macOS clipboard works across the terminal panes.
