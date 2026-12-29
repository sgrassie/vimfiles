runtime bundle/vim-pathogen/autoload/pathogen.vim

"ALE replaced Syntastic. Git can leave the old folder behind when it updates an
"existing clone, and the two plugins conflict, so never load it.
let g:pathogen_disabled = ['syntastic']
call pathogen#infect()

"Where these files live: ~/.vim on Mac and Linux, ~/vimfiles on Windows
let s:vimfiles = fnamemodify(resolve(expand('<sfile>:p')), ':h')

"Having a vimrc makes Vim skip its own defaults, so load them explicitly.
"This has to come after pathogen, because it turns filetype detection on.
unlet! g:skip_defaults_vim
runtime defaults.vim

colorscheme Sunburst

if has("win32") || has("win64")
    "Only when no files were given: 'vim file.txt' has to open the file in the
    "folder it was run from
    if argc() == 0 && isdirectory('c:\dev')
        cd c:\dev
    endif
endif

set nocompatible
set laststatus=2
set encoding=utf-8
set shortmess=a
set cmdheight=2

"prefer spaces over tabs...
set tabstop=8 softtabstop=0 expandtab shiftwidth=4 smarttab

"Extras that ship with Vim. Older versions lack some of them, so ignore errors.
"comment: gcc toggles a comment. editorconfig: follow .editorconfig files.
"matchit: % jumps between matching tags. hlyank: briefly highlight yanked text.
silent! packadd! comment
silent! packadd! editorconfig
silent! packadd! matchit
silent! packadd! hlyank

"Searching: ignore case unless the pattern contains a capital
set ignorecase smartcase hlsearch
"Ctrl+L clears the search highlight as well as redrawing
nnoremap <silent> <C-L> :nohlsearch<CR><C-L>

"Keep undo history between sessions
if has('persistent_undo')
    if !isdirectory(s:vimfiles . '/undo')
        call mkdir(s:vimfiles . '/undo', 'p', 0700)
    endif
    let &undodir = s:vimfiles . '/undo//'
    set undofile
endif

syntax enable 
filetype plugin indent on

autocmd BufNewFile,BufReadPost *.cls set filetype=vb

if has("gui_running")
    "The font syntax differs per platform. Later fonts are fallbacks.
    if has("gui_win32")
        set guifont=Hack:h10,Cascadia_Mono:h10,Consolas:h10
        if has("directx")
            set renderoptions=type:directx
        endif
    elseif has("gui_macvim")
        set guifont=Hack-Regular:h12,Menlo-Regular:h12
    elseif has("gui_gtk")
        set guifont=Hack\ 10,Monospace\ 10
    endif
endif

"au GUIEnter * simalt ~x "fullscreen ahead
set number

"delimitmate options
let delimitMate_autoclose = 1
let delimitMate_smart_quotes = 1

"Ctrl+j and Ctrl+k move lines
"Not Alt: Vim can't tell Alt+j and Alt+k from accented letters
"From: https://vim.wikia.com/wiki/Moving_lines_up_or_down
nnoremap <C-j> :m .+1<CR>==
nnoremap <C-k> :m .-2<CR>==
vnoremap <C-j> :m '>+1<CR>gv=gv
vnoremap <C-k> :m '<-2<CR>gv=gv

"NerdTree stuff
let g:NERDTreeChDirMode = 2
map <F1> <ESC>:NERDTreeToggle<RETURN>

"TagBar stuff
if has("win32") || has("win64")
    let g:tagbar_ctags_bin = s:vimfiles . '\bin\ctags.exe'
endif

"autocmd VimEnter * nested :call tagbar#autoopen(1)
"autocmd FileType * nested :call tagbar#autoopen(0)
"autocmd BufEnter * nested :call tagbar#autoopen(0)
nmap <F9> :TagbarToggle<CR>

set wildignore+=*\\tmp\\*,*.swp,*.zip,*.exe,*.class,*.swp,*/tmp/*

"With ripgrep installed, :grep and CtrlP search the whole project and skip
"anything in .gitignore. Without it they work as they always have.
if executable('rg')
    set grepprg=rg\ --vimgrep\ --smart-case
    set grepformat=%f:%l:%c:%m
    let g:ctrlp_user_command = 'rg --files --hidden --glob "!.git" --glob "!*.sw[a-p]" %s'
    let g:ctrlp_use_caching = 0
endif
"Show the results of :grep when there are any
autocmd QuickFixCmdPost grep,grepadd cwindow

let g:vim_markdown_folding_disabled=1

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"
" Completion
"
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
"Showmatch significantly slows down omnicomplete
"when the first match contains parentheses.
set noshowmatch

"SuperTab: use a file type's own completion where it has one, otherwise
"complete from words in the open buffers. SuperTab needs Vim 9 or later.
let g:SuperTabDefaultCompletionType = 'context'
let g:SuperTabCompletionContexts = ['s:ContextText', 's:ContextDiscover']
let g:SuperTabContextDiscoverDiscovery = ["&omnifunc:<c-x><c-o>", "&completefunc:<c-x><c-u>"]
let g:SuperTabContextDefaultCompletionType = "<c-n>"
let g:SuperTabClosePreviewOnPopupClose = 1

"don't autoselect first item in omnicomplete, show if only one item (for preview)
"remove preview if you don't want to see any documentation whatsoever.
set completeopt=longest,menuone,preview

"Move the preview window (code documentation) to the bottom of the screen, so it doesn't move the code!
"You might also want to look at the echodoc plugin
set splitbelow

" how long to wait (in ms) before CursorHold fires and the swap file is written
set updatetime=500
" more room for messages, so fewer 'Press Enter to continue' prompts
set cmdheight=2

"Don't ask to save when changing buffers
set hidden

" Enable omni completion.
autocmd FileType css setlocal omnifunc=csscomplete#CompleteCSS
autocmd FileType html,markdown setlocal omnifunc=htmlcomplete#CompleteTags
autocmd FileType javascript setlocal omnifunc=javascriptcomplete#CompleteJS
autocmd FileType xml setlocal omnifunc=xmlcomplete#CompleteTags
