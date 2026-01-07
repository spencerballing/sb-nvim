# Modern Neovim Configuration

<p align="center">
   <img src="./screenshot/example-ss.png" alt="Example Neovim Screenshot" width="800" />
   <br />
   <em>Example: Modern Neovim with LSP, Tree-sitter, and Tmux integration</em>
</p>

A streamlined Neovim configuration with native LSP, Tree-sitter syntax highlighting, and Tmux integration. Optimized for full-stack development with JavaScript/TypeScript, React, Go, Python, and more.

## Features

- **Native LSP** - Direct LSP configuration (no Mason), globally installed servers
- **Tree-sitter Syntax Highlighting** - AST-based highlighting for Neovim 0.11+
- **Auto-completion** - Intelligent completion with nvim-cmp + LSP
- **Auto-pairing** - Smart bracket/quote pairing with nvim-autopairs
- **Formatting** - conform.nvim with Prettier and language-specific formatters
- **Linting** - nvim-lint with ESLint
- **FZF Integration** - Fuzzy file finder and ripgrep text search
- **Git Integration** - vim-fugitive for Git operations
- **GitHub Copilot** - AI pair programming assistant
- **Markdown Preview** - Live browser preview with real-time updates
- **Tmux Integration** - Seamless navigation between Vim and Tmux panes

## Quick Start

```bash
cd ~/.config/nvim-config
./install.sh
```

Then open Neovim and install plugins:
```vim
nvim
:PlugInstall
```

## Requirements

- **Neovim 0.11.0+** (required for Tree-sitter support)
- **Node.js 18+** (for LSP servers and formatters)
- **Git** (for plugin management)
- **FZF** (for fuzzy finding)
- **ag (The Silver Searcher)** (for text search)
- **gcc or clang** (for compiling Tree-sitter parsers)

## Installed LSP Servers

The install script automatically installs:

- **TypeScript/JavaScript** - `typescript-language-server`
- **JSON/HTML/CSS/ESLint** - `vscode-langservers-extracted`
- **Lua** - `lua-language-server`
- **Go** - `gopls` (if Go is installed)

## Complete Keybindings Reference

### Leader Key
- `<Space>` - Leader key for all custom mappings

### File Navigation

#### NERDTree
- `<Leader>n` (Space+n) - Toggle NERDTree file explorer

#### FZF Fuzzy Finder
- `<Leader>f` (Space+f) - Find files (respects .gitignore)
- `<Leader>F` (Space+Shift+f) - Search text in files (using ag)
- `<Leader>t` (Space+t) - List and switch buffers

### Buffer Management
- `<Tab>` - Next buffer
- `<Shift-Tab>` - Previous buffer
- `<Leader>q` (Space+q) - Delete buffer (keeps window open)

### LSP Features

#### Navigation
- `gd` - Go to definition
- `gy` - Go to type definition
- `gi` - Go to implementation
- `gr` - Find references
- `K` - Show hover documentation

#### Code Actions
- `<Leader>rn` (Space+rn) - Rename symbol
- `<Leader>ca` (Space+ca) - Code action menu
- `<Leader>lf` (Space+lf) - Format buffer with LSP

### Formatting
- `:Format` - Format file with conform.nvim
- `:Prettier` - Format file with Prettier
- `<Leader>lf` - Format buffer with LSP

### Development Helpers
- `<Leader>l` (Space+l) - Insert console.log with file/line/variable

### Window/Split Management

#### Navigation (works with Tmux)
- `<Ctrl-h>` - Move to left split/pane
- `<Ctrl-j>` - Move to bottom split/pane
- `<Ctrl-k>` - Move to top split/pane
- `<Ctrl-l>` - Move to right split/pane

#### Resizing
- `Alt-h` - Decrease width (Option+h on Mac)
- `Alt-l` - Increase width (Option+l on Mac)
- `Alt-j` - Decrease height (Option+j on Mac)
- `Alt-k` - Increase height (Option+k on Mac)

### Git (vim-fugitive)
- `:Git` or `:G` - Git command interface
- `:Git status` - Git status
- `:Git commit` - Git commit
- `:Git push` - Git push
- `:Git diff` - Git diff
- `:Gvdiffsplit` - Vertical diff split
- `:GBrowse` - Open file on GitHub/GitLab

### GitHub Copilot
- `<Tab>` - Accept Copilot suggestion (in insert mode)
- `<Alt-]>` - Next suggestion
- `<Alt-[>` - Previous suggestion
- `:Copilot setup` - Initial setup
- `:Copilot enable` - Enable Copilot
- `:Copilot disable` - Disable Copilot

### Comments (Comment.nvim)
- `gcc` - Toggle line comment (normal mode)
- `gbc` - Toggle block comment (normal mode)
- `gc` - Toggle comment (visual mode)
- `gb` - Toggle block comment (visual mode)

### Markdown Preview
- `<Leader>mp` (Space+mp) - Toggle markdown preview in browser
- `<Leader>ms` (Space+ms) - Stop markdown preview
- `:MarkdownPreview` - Start preview
- `:MarkdownPreviewStop` - Stop preview
- `:MarkdownPreviewToggle` - Toggle preview

**Features:**
- Live preview with real-time updates as you type
- Synchronized scrolling with cursor position
- GitHub-flavored markdown support
- Math rendering (KaTeX)
- Mermaid diagrams, flowcharts, sequence diagrams
- Auto-closes when switching buffers

## Tmux Keybindings

### Prefix Key
- `Ctrl-a` - Tmux prefix (instead of default Ctrl-b)

### Session Management
- `Ctrl-a d` - Detach from session
- `tmux attach` - Reattach to session
- `tmux ls` - List sessions

### Window Management
- `Ctrl-a c` - Create new window
- `Ctrl-a ,` - Rename window
- `Ctrl-a n` - Next window
- `Ctrl-a p` - Previous window
- `Ctrl-a 0-9` - Switch to window by number
- `Ctrl-a &` - Kill window

### Pane Management

#### Splitting
- `Ctrl-a |` - Split pane horizontally (left/right)
- `Ctrl-a \` - Split pane horizontally before current
- `Ctrl-a -` - Split pane vertically (top/bottom)
- `Ctrl-a _` - Split pane vertically before current

#### Navigation (seamless with Neovim)
- `Ctrl-h` - Move to left pane/vim split
- `Ctrl-j` - Move to bottom pane/vim split
- `Ctrl-k` - Move to top pane/vim split
- `Ctrl-l` - Move to right pane/vim split

#### Resizing
- `Ctrl-a h` - Resize pane left
- `Ctrl-a j` - Resize pane down
- `Ctrl-a k` - Resize pane up
- `Ctrl-a l` - Resize pane right
- `Ctrl-a m` - Maximize/restore pane (zoom)

#### Pane Operations
- `Ctrl-a x` - Kill pane
- `Ctrl-a z` - Toggle pane zoom
- `Ctrl-a {` - Move pane left
- `Ctrl-a }` - Move pane right

### Copy Mode (Vi-style)
- `Ctrl-a v` - Enter copy mode
- `v` - Start selection (in copy mode)
- `y` - Copy selection to system clipboard
- `Enter` - Copy selection to system clipboard
- `I` - Exit copy mode
- `q` - Exit copy mode

### Tmux Configuration
- `Ctrl-a r` - Reload tmux configuration
- `Ctrl-a :` - Tmux command prompt

### Tmux Plugins (installed via TPM)
- `Ctrl-a I` (capital i) - Install plugins
- `Ctrl-a U` - Update plugins
- `Ctrl-a Alt-u` - Uninstall plugins

## Configuration Structure

```
~/.config/nvim-config/
├── init.vim              # Main configuration
├── plugins.vim           # Plugin declarations
├── lua/
│   ├── lsp/
│   │   ├── init.lua      # LSP loader
│   │   └── servers.lua   # LSP server configs
│   ├── completion/
│   │   └── cmp.lua       # Completion config
│   ├── formatting/
│   │   ├── conform.lua   # Formatter config
│   │   └── lint.lua      # Linter config
│   └── autopairs-config.lua
├── tmux.conf             # Tmux configuration
├── install.sh            # Installation script
└── uninstall.sh          # Uninstall script
```

## Themes

**Current**: OneDark (darker variant)

To switch to Tender theme:
```vim
" Edit init.vim and change:
colorscheme onedark
" To:
colorscheme tender
```

## Uninstall

To completely remove the configuration:

```bash
cd ~/.config/nvim-config
./uninstall.sh
```

This will remove:
- All Neovim configuration symlinks
- All plugins and data
- Tmux configuration symlink
- Optionally: global npm packages (LSP servers)

## Troubleshooting

### Syntax highlighting not working

1. Check Tree-sitter parsers: `:checkhealth nvim-treesitter`
2. Install missing parsers: `:TSInstall javascript typescript tsx lua`
3. Verify Tree-sitter is active: `:lua print(vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()])`

### LSP not working

1. Check LSP status: `:LspInfo`
2. Verify servers are installed:
   ```bash
   which typescript-language-server
   which lua-language-server
   ```
3. Check LSP logs: `:LspLog`

### FZF not working

1. Verify installation: `which fzf ag`
2. Test commands: `:Files` `:Ag` `:Buffers`

### Markdown Preview not working

1. Ensure the plugin is installed: `:PlugInstall`
2. Build the preview server: `:call mkdp#util#install()`
3. Check if Node.js is installed: `which node`
4. Open a markdown file and try: `:MarkdownPreview`

## Plugin Credits

- [vim-plug](https://github.com/junegunn/vim-plug) - Plugin manager
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) - LSP configurations
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) - Tree-sitter integration
- [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) - Completion engine
- [conform.nvim](https://github.com/stevearc/conform.nvim) - Formatting
- [nvim-lint](https://github.com/mfussenegger/nvim-lint) - Linting
- [nvim-autopairs](https://github.com/windwp/nvim-autopairs) - Auto-pairing
- [fzf.vim](https://github.com/junegunn/fzf.vim) - Fuzzy finder
- [vim-fugitive](https://github.com/tpope/vim-fugitive) - Git integration
- [markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim) - Markdown preview
- [vim-tmux-navigator](https://github.com/christoomey/vim-tmux-navigator) - Tmux/Vim navigation
