" ===================================================================
" Vim-Plug Plugin Manager
" Auto-install if not present
" ===================================================================
if empty(glob('~/.config/nvim/autoload/plug.vim'))
  silent !curl -fLo ~/.config/nvim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
endif

call plug#begin('~/.local/share/nvim/plugged')

" ===================================================================
" Core Editing Enhancements
" ===================================================================
" Auto pairs for '(' '[' '{' (modern Lua-based alternative)
Plug 'windwp/nvim-autopairs'

" Commenting
Plug 'numToStr/Comment.nvim'

" ===================================================================
" Native LSP Stack
" ===================================================================
" LSP configurations
Plug 'neovim/nvim-lspconfig'

" Completion engine
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'     " LSP completion source
Plug 'hrsh7th/cmp-buffer'       " Buffer word completion
Plug 'hrsh7th/cmp-path'         " File path completion
Plug 'hrsh7th/cmp-cmdline'      " Command-line completion

" Snippet engine (required for nvim-cmp)
Plug 'L3MON4D3/LuaSnip'
Plug 'saadparwaiz1/cmp_luasnip'
Plug 'rafamadriz/friendly-snippets'  " VS Code style snippets

" Formatting
Plug 'stevearc/conform.nvim'

" Linting
Plug 'mfussenegger/nvim-lint'

" ===================================================================
" Syntax Highlighting
" ===================================================================
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

" ===================================================================
" Themes
" ===================================================================
Plug 'jacoborus/tender.vim'
Plug 'navarasu/onedark.nvim'
Plug 'hallzy/lightline-onedark'

" ===================================================================
" Status Line
" ===================================================================
Plug 'itchyny/lightline.vim'

" ===================================================================
" File Navigation
" ===================================================================
" FZF Fuzzy Finder
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" NERDTree File Explorer with Git integration
Plug 'preservim/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'

" ===================================================================
" Buffer & Window Management
" ===================================================================
Plug 'qpkorr/vim-bufkill'           " Close buffers without closing windows
Plug 'christoomey/vim-tmux-navigator'  " Seamless tmux/vim navigation

" ===================================================================
" Git Integration
" ===================================================================
Plug 'tpope/vim-fugitive'

" ===================================================================
" AI Assistant
" ===================================================================
Plug 'github/copilot.vim'

" ===================================================================
" Markdown
" ===================================================================
Plug 'iamcco/markdown-preview.nvim', { 'do': 'cd app && yarn install' }

call plug#end()
