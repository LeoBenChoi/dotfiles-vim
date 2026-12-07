set nu
colorscheme habamax

" Leader 键设为空格
let mapleader = " "
let maplocalleader = " "
" 释放空格默认的“向右移动”行为，便于作为 leader 使用
nnoremap <SPACE> <Nop>
set number relativenumber " 显示绝对行号（当前行） " 显示相对行号（其他行）

""""""""""""""""""""""""""""""""""""""""""" 来自官网，永久保存
" 将以下内容放入一个 autocmd 组，这样可以通过以下命令还原它们：
" :augroup vimStartup | au! | augroup END"
augroup vimStartup
	au!
	" 编辑文件时，始终跳转到上次光标停留的位置。
	" 如果位置无效、处于事件处理程序中（例如在 gvim 拖拽文件时），
	" 或编辑 commit message 文件（通常是新的缓冲区）时则不执行跳转。
	autocmd BufReadPost *
				\ if line("'\"") >= 1 && line("'\"") <= line("$") && &ft !~# 'commit'
				\ |   exe "normal! g`\""
				\ | endif
augroup END

" ========================
" 文件备份与恢复
" ========================

let g:is_win = has("win32") || has("win64")
let g:vim_dir = g:is_win ? ($HOME . '/vimfiles') : ($HOME . '/.vim')

" 备份设置（路径随 g:vim_dir：Win=vimfiles，Linux=.vim）
set backup
let &backupdir = g:vim_dir . '/.backup//'
if !isdirectory(expand(&backupdir))
	call mkdir(expand(&backupdir), 'p')
endif
set backupext=.bak

" 交换文件
set swapfile
let &directory = g:vim_dir . '/.swap//'
if !isdirectory(expand(&directory))
	call mkdir(expand(&directory), 'p')
endif

" 持久化撤销
set undofile
let &undodir = g:vim_dir . '/.undo//'
if !isdirectory(expand(&undodir))
	call mkdir(expand(&undodir), 'p')
endif

" 折叠视图保存目录（固定为 .view，便于纳入 .gitignore）
let &viewdir = g:vim_dir . '/.view//'
if !isdirectory(expand(&viewdir))
	call mkdir(expand(&viewdir), 'p')
endif


set viewoptions=folds,options,cursor,unix,slash,localoptions
augroup vimView
	au!
	autocmd BufWinLeave *
				\ if expand('<afile>') != ''
				\ && &l:buftype == ''
				\ && &ft !~# 'commit'
				\ |   mkview
				\ | endif
	autocmd BufWinEnter *
				\ if expand('<afile>') != ''
				\ && &l:buftype == ''
				\ && &ft !~# 'commit'
				\ |   loadview
				\ | endif
augroup END

call plug#begin()

command! -nargs=+ NodePlug if executable('node') | execute 'Plug ' . <q-args> | endif
command! -nargs=+ PyPlug if has('python3') | execute 'Plug ' . <q-args> | endif
command! -nargs=+ Vim9Plug if has('vim9script') | execute 'Plug ' . <q-args> | endif

" 核心插件 lsp
Vim9Plug 'yegappan/lsp'

" Git
Plug 'airblade/vim-gitgutter' " 左侧显示修改标记 (+ ~ -)
Plug 'tpope/vim-fugitive' " Git 包装器 & 分支信息获取

" 状态栏
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

" 主题
" Plug 'Rigellute/shades-of-purple.vim'
" Plug 'cocopon/iceberg.vim'
" Plug 'atelierbram/vim-colors_atelier-schemes'
" Plug 'shrikecode/kyotonight.vim'
" Plug 'embark-theme/vim', { 'as': 'embark', 'branch': 'main' }
" Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'pineapplegiant/spaceduck', { 'branch': 'main' }

" 快速注释 (gcc 注释行, gc+选区 注释块)
Plug 'tpope/vim-commentary'
"

" 启动页
Plug 'mhinz/vim-startify'

" 中文帮助文档（浅克隆，减轻网络中断）
Plug 'yianwillis/vimcdoc', {'depth': 1}

" 符号大纲与函数列表视图
" Plug 'liuchengxu/vista.vim'

" 侧边栏
Plug 'preservim/nerdtree'

" 图标 在最后
Plug 'ryanoasis/vim-devicons'

call plug#end()

set cursorline

" ========================
" 全局快捷键
" ========================

" 打开或关闭 NERDTree
nnoremap <silent> <leader>e :NERDTreeToggle<CR>
