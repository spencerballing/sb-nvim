" ===================================================================
" Neovim Configuration
" Modern LSP-based setup
" ===================================================================

source $HOME/.config/nvim/plugins.vim

" ===================================================================
" GENERAL SETTINGS
" ===================================================================
set termguicolors           " Enable true color support
syntax off                  " Disable legacy syntax (using Tree-sitter instead)
set t_Co=256                " Make sure terminal is 256 colors
set encoding=utf-8          " The encoding displayed
set hidden                  " Required for multiple buffers
set nowrap                  " Display long lines as one line
set clipboard+=unnamedplus  " Use system clipboard
set mouse=a                 " Enable mouse support
set shell=$SHELL            " Use system default shell
set nu                      " Line numbers on
set expandtab               " Use spaces instead of tabs
set smarttab                " Makes tabbing smarter
set autoindent              " Auto indenting
set tabstop=2               " Insert 2 spaces for tab
set shiftwidth=2            " Number of space characters for indentation
set cursorline              " Highlight the current line
set hlsearch                " Highlight search results
set pumheight=10            " Popup menu height

" More natural splits
set splitbelow
set splitright

" LSP-specific settings
set nobackup
set nowritebackup
set updatetime=300          " Faster completion
set signcolumn=yes          " Always show sign column (for diagnostics)
set autoread                " Auto-reload files changed outside vim

" Auto-reload files changed externally
augroup AutoReload
  autocmd!
  " Check for file changes on various events
  autocmd FocusGained,BufEnter,CursorHold,CursorHoldI * checktime
  " Also check when moving cursor (but with throttling via updatetime)
  autocmd CursorMoved,CursorMovedI * silent! checktime
  " Notification when file is auto-reloaded
  autocmd FileChangedShellPost * echohl WarningMsg | echo "File changed on disk. Buffer reloaded." | echohl None
augroup END

" ===================================================================
" THEME
" ===================================================================
colorscheme onedark         " Primary theme (can switch to 'tender')

" Configure onedark theme
let g:onedark_config = {
    \ 'style': 'darker',
\}

" For Neovim 0.1.3 and 0.1.4
let $NVIM_TUI_ENABLE_TRUE_COLOR=1

" Lightline status bar theme
let g:lightline = { 'colorscheme': 'onedark' }

" Vertical split color
hi VertSplit guifg=#111111 ctermfg=233 guibg=#111111 ctermbg=233 gui=NONE cterm=NONE

" ===================================================================
" NERDTREE CONFIGURATION
" ===================================================================

" Enable syntax highlighting for NERDTree specifically
augroup NERDTreeHighlight
  autocmd!
  autocmd FileType nerdtree syntax enable
augroup END

" NERDTree settings
let NERDTreeShowHidden=1           " Show hidden files
let NERDTreeMinimalUI=1            " Minimal UI
let NERDTreeDirArrows=1            " Use arrows instead of + and ~
let NERDTreeIgnore=['\.git$', '\.DS_Store$', 'node_modules']
let NERDTreeAutoRefresh=1          " Auto-refresh when files change
let NERDTreeCascadeOpenSingleChildDir=1

" Auto-refresh NERDTree when entering it or when files change
augroup NERDTreeAutoRefresh
  autocmd!
  autocmd BufEnter NERD_tree_* silent! :NERDTreeRefreshRoot
  autocmd FocusGained * if exists("t:NERDTreeBufName") && bufwinnr(t:NERDTreeBufName) != -1 | NERDTreeRefreshRoot | endif
augroup END

" ===================================================================
" NATIVE LSP & COMPLETION SETUP
" ===================================================================

" Load Native LSP
lua require('lsp')

" Load completion engine
lua require('completion.cmp')

" Load formatters
lua require('formatting.conform')

" Load linters
lua require('formatting.lint')

" Load Comment.nvim
lua require('Comment').setup()

" Load nvim-autopairs
lua require('autopairs-config')

" Load Tree-sitter (Neovim 0.11+ with nvim-treesitter rewrite)
lua << EOF
-- Configure nvim-treesitter for parser management
require('nvim-treesitter').setup {
  install_dir = vim.fn.stdpath('data') .. '/site',
}

-- Register language aliases for JSX/TSX files
vim.treesitter.language.register("javascript", "javascriptreact")
vim.treesitter.language.register("typescript", "typescriptreact")

-- Enable Tree-sitter highlighting for specific filetypes
-- Using FileType autocmd as recommended for Neovim 0.11+
vim.api.nvim_create_autocmd('FileType', {
  pattern = {
    'javascript', 'javascriptreact', 'jsx',
    'typescript', 'typescriptreact', 'tsx',
    'json', 'lua', 'python', 'go',
    'html', 'css', 'markdown', 'bash', 'sh'
  },
  callback = function(args)
    local buf = args.buf
    -- Start Tree-sitter highlighting for this buffer
    vim.treesitter.start(buf)
  end,
})
EOF

" Format commands
command! -nargs=0 Format :lua require('conform').format({ async = true, lsp_fallback = true })
command! -nargs=0 Prettier :lua require('conform').format({ async = true, lsp_fallback = true })

" Tree-sitter commands
command! TSInstallAll lua require('nvim-treesitter').install({'javascript', 'typescript', 'tsx', 'json', 'lua', 'go', 'python', 'html', 'css', 'markdown', 'bash'})
command! TSStatus lua vim.cmd('checkhealth nvim-treesitter')

" ===================================================================
" KEY BINDINGS
" ===================================================================

" Space as leader key
let mapleader="\<Space>"

" NERDTree toggle
map <Leader>n :NERDTreeToggle<CR>

" Console log helper
nnoremap <silent><Leader>l :put =printf('console.log(`[%s:%d] %s:`,  %s);', expand('%'), line('.'), expand('<cword>'), expand('<cword>'))<CR>

" Buffer navigation
nnoremap <TAB> :bnext<CR>
nnoremap <S-TAB> :bprevious<CR>

" Mouse scroll
nnoremap <ScrollWheelRight> :resize +3<CR>
nnoremap <S-ScrollWheelRight> :resize +3<CR>
map <ScrollWheelRight> 5z<Right>

" ===================================================================
" SPLIT MANAGEMENT
" ===================================================================

" Resize splits (Option+j/k/h/l on Mac, Alt+j/k/h/l on Linux)
nnoremap ∆ :resize -3<CR>
nnoremap ˚ :resize +3<CR>
nnoremap ˙ :vertical resize -3<CR>
nnoremap ¬ :vertical resize +3<CR>

" Split navigation (Ctrl+h/j/k/l)
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-h> <C-w>h
nnoremap <C-l> <C-w>l

" ===================================================================
" FZF FUZZY FINDER
" ===================================================================

" Use ag to respect .gitignore
let $FZF_DEFAULT_COMMAND='ag --nocolor --ignore node_modules -g ""'

" FZF file finder
nnoremap <Leader>f :Files<CR>

" FZF text search (via ag)
nnoremap <Leader>F :Ag<CR>

" FZF buffer list
nnoremap <Leader>t :Buffers<CR>

" Delete buffer (BD from vim-bufkill)
map <Leader>q :BD<CR>

" Use ag instead of ack
if executable('ag')
  let g:ackprg = 'ag --vimgrep'
endif

" ===================================================================
" MARKDOWN PREVIEW
" ===================================================================

" markdown-preview.nvim configuration
let g:mkdp_auto_start = 0                      " Don't auto-start preview
let g:mkdp_auto_close = 1                      " Auto-close preview when changing buffers
let g:mkdp_refresh_slow = 0                    " Refresh on typing (0) or save (1)
let g:mkdp_command_for_global = 0              " Only available for markdown files
let g:mkdp_open_to_the_world = 0               " Only accessible from localhost
let g:mkdp_browser = ''                        " Use system default browser
let g:mkdp_preview_options = {
    \ 'mkit': {},
    \ 'katex': {},
    \ 'uml': {},
    \ 'maid': {},
    \ 'disable_sync_scroll': 0,
    \ 'sync_scroll_type': 'middle',
    \ 'hide_yaml_meta': 1,
    \ 'sequence_diagrams': {},
    \ 'flowchart_diagrams': {},
    \ 'content_editable': v:false,
    \ 'disable_filename': 0,
    \ 'toc': {}
    \ }

" Markdown preview keybindings
nnoremap <Leader>mp :MarkdownPreviewToggle<CR>
nnoremap <Leader>ms :MarkdownPreviewStop<CR>

function! Filename()
  return expand('%')
endfunction
