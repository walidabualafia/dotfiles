" Custom ViM Configuration
" VERSION 1.0 (2023)
" Author: Walid Abu Al-Afia (c)

set nocompatible              " be iMproved, required
filetype off                  " required

" vim-plug
"
call plug#begin('~/.vim/plugged')

" style
Plug 'fatih/molokai', { 'commit': 'c3c3cc749ce7a58fad9584d904da204cc21ac26c' }
Plug 'roosta/srcery', { 'commit': 'b6cfbe90d6506fbdfe525d35787b487a9a6febb9' }
Plug 'morhetz/gruvbox', { 'commit': '697c00291db857ca0af00ec154e5bd514a79191f' }
Plug 'tpope/vim-sensible', { 'commit': '0ce2d843d6f588bb0c8c7eec6449171615dc56d9' }
Plug 'flazz/vim-colorschemes', { 'commit': 'fd8f122cef604330c96a6a6e434682dbdfb878c9' }
Plug 'lifepillar/vim-solarized8', { 'commit': '4433b4411de92b2446a4d32f0d8bf1b25c476bf9' }
Plug 'NLKNguyen/papercolor-theme', { 'commit': '0cfe64ffb24c21a6101b5f994ca342a74c977aef' }

" google code format
Plug 'google/vim-glaive', { 'commit': '3c5db8d279f86355914200119e8727a085863fcd' }
Plug 'google/vim-maktaba', { 'commit': 'fe95bb10f6bb250943a44632107f6a3d76ce5f28' }
Plug 'google/vim-codefmt', { 'commit': 'ff464a478202df40ae484e6e94a1d56587fcc69e' }

" go support
Plug 'fatih/vim-go', { 'commit': 'f4b4ba17035aebcd222df90375c1cbb1dc4d8c5b' }

" vim-airline
Plug 'vim-airline/vim-airline', { 'commit': '1586662296c9dc946083e17cb6a4ef0b3e7c0d68' }
Plug 'vim-airline/vim-airline-themes', { 'commit': '77aab8c6cf7179ddb8a05741da7e358a86b2c3ab' }

" tex support
Plug 'lervag/vimtex', { 'commit': '182ad387e3f3107699483606c9a2b6648f8437b2' }

call plug#end()

" When edition a file, always jump to the last knows cursor position.
" Don't do it when the position is invalid or when inside an event handler
" (happens when dropping a file on gvim).
autocmd BufReadPost *
      \ if line("'\"") > 0 && line("'\"") <= line("$") |
      \ exe "normal g`\"" |
      \ endif

syntax on

" Put the terminal back in the mode you found it upon exiting
"set t_ti= t_te=

" For DOS (and GUIs). Make the cursor a block.
set guicursor=a:hor10-blinkon0

"
" Don't use these chars to separate words.
set isk+=_,$,@,%,#,-

" Don't highlight search results (annoying)
set nohlsearch

" Highlight matching parentheses
set showmatch

" Show when in Insert mode
set showmode

" Make actions smoother
set ttyfast

" Blink the terminal instead of ringing
set vb

" Make backups
set bk
"
" Put backups in this dir
set bdir=~/.vimbackups

" Case-sensitive searches
map \ /\C
"
" Searches are incremental (like emacs)
set incsearch

" Enable vim wild menu functionality
set wildmenu
"
" Ignore certain files in the wild menu
set wildignore=*.[oa],*~
"
" Make the wild menu output long
set wildmode=list:longest

" Show cursor position and location in file
set ruler

setlocal numberwidth=3

" Make default tab size 2 spaces
set tabstop=2 
set shiftwidth=2 
set expandtab

" For tmux, use 8 space tabs
set ts=8

" Display the status line always
set ls=2

" Status line height always 2
set ch=2

" Report every change
set report=0

" Setting textwidth is obnoxious because it breaks copy-paste.
set textwidth=0

" Customize the status bar
set statusline=%-30.50(%n\ %f\ %m%h%r%w%)%l/%L\ (%p%%),\ %c\ %<%=%(\(%{bufnr(\"#\")}\ %{bufname(\"#\")})%)

" vim-formatter
if executable("python3")
  let g:python3_host_prog = exepath("python3")
endif
"
" Use :AutoFormat or <F3> to auto format file
noremap <F3> :Autoformat<CR>
"
" Automatically auto format upon saving file
"au BufWrite * :Autoformat

" Custom autoformat per file type
augroup autoformat_settings
  autocmd FileType bzl AutoFormatBuffer buildifier
  autocmd FileType c,cpp,proto,javascript AutoFormatBuffer clang-format
  autocmd FileType dart AutoFormatBuffer dartfmt
  autocmd FileType go AutoFormatBuffer gofmt
  autocmd FileType gn AutoFormatBuffer gn
  autocmd FileType html,css,sass,scss,less,json AutoFormatBuffer js-beautify
  autocmd FileType java AutoFormatBuffer google-java-format
  autocmd FileType python AutoFormatBuffer autopep8
augroup END

" Do not auto-indent text files
autocmd FileType txt,vim let b:autoformat_autoindent=0
autocmd FileType tex set spell

" Remap switching between panes
nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-L> <C-W><C-L>
nnoremap <C-H> <C-W><C-H>
set splitbelow
set splitright

set formatoptions+=t
set autoindent

" Highlight the current line when you do a search, and remove the highlight
" when the cursor moves.
hi CursorLine cterm=reverse
com! LINE :exe 'se cul'
au CursorMoved * :se nocul
au CursorMovedI * :se nocul
noremap n nzz:LINE<CR>
noremap N Nzz:LINE<CR>
noremap * *zz:LINE<CR>
noremap # #zz:LINE<CR>

" Use XTerm 256 colors
set t_Co=256

" Set the background color scheme
set background=dark
"set background=light

" COLOR SCHEME (native)
"
"colorscheme srcery
colorscheme srcery

" 256_noir
"set cursorline
"highlight CursorLine cterm=NONE ctermfg=NONE ctermbg=233 guifg=NONE guibg=#121212
"autocmd InsertEnter * highlight CursorLine cterm=NONE ctermfg=NONE ctermbg=234 guifg=NONE guibg=#1c1c1c
"autocmd InsertLeave * highlight CursorLine cterm=NONE ctermfg=NONE ctermbg=233 guifg=NONE guibg=#121212

" gruvbox
"let g:gruvbox_italic=1
"
"let &t_8f="\<Esc>[38;2;%lu;%lu;%lum"
"let &t_8b="\<Esc>[48;2;%lu;%lu;%lum"
"set termguicolors

" molokai
"let g:rehash256 = 1

" srcery
"let g:srcery_italic = 1
"let g:srcery_bold = 1

"
" ycm
"
"let g:ycm_global_ycm_extra_conf = '~/.ycm_extra_conf.py'

" vim-go stuff
autocmd FileType go nmap <Leader>i <Plug>(go-info)
let g:go_auto_type_info = 1
set updatetime=100
let g:go_auto_sameids = 1

" vim-airline theme
"let g:airline_theme='google_light'
let g:airline_theme='monochrome'

if !exists('g:airline_symbols')
  let g:airline_symbols = {}
endif

" powerline symbols
let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''
let g:airline_symbols.branch = ''
let g:airline_symbols.colnr = ' ℅:'
let g:airline_symbols.readonly = ''
let g:airline_symbols.linenr = ' :'
let g:airline_symbols.maxlinenr = '☰ '
let g:airline_symbols.dirty='⚡'

" Emmet config
"
" enable all functions
let g:user_emmet_mode='inv'
"
" only enable in html and css
let g:user_emmet_install_global=0
autocmd FileType html,css,js EmmetInstall
"
" rebind action key
let g:user_emmet_leader_key=','

let g:tagalong_verbose=1

" keep source trees clean
set backupdir=~/.vimswp
set directory=~/.vimswp
set undodir=~/.vimswp

" show hybrid line numbers.
set number relativenumber

" toggle relative and line number
augroup numbertoggle
  autocmd!
  autocmd BufEnter,FocusGained,InsertLeave * set relativenumber
  autocmd BufLeave,FocusLost,InsertEnter * set norelativenumber
augroup END
