:set relativenumber
:set number
:set autoindent
:set tabstop=4
:set shiftwidth=4
:set smarttab
:set softtabstop=4
:set mouse=a
set updatetime=300
set signcolumn=yes
syntax on
filetype plugin indent on
set termguicolors

" Use a stable default shell for Vim commands on Windows.
if has('win32') || has('win64')
    set shell=cmd.exe
endif

call plug#begin()

" General Plugins
Plug 'https://github.com/tpope/vim-surround' " Surrounding ysw)
Plug 'https://github.com/preservim/nerdtree' " NerdTree
Plug 'https://github.com/tpope/vim-commentary' " For Commenting gcc & gc
Plug 'https://github.com/vim-airline/vim-airline' " Status bar
Plug 'https://github.com/lifepillar/pgsql.vim' " PostgreSQL Plugin
Plug 'https://github.com/rafi/awesome-vim-colorschemes' " Retro Color Scheme
Plug 'https://github.com/ryanoasis/vim-devicons' " Developer Icons
Plug 'https://github.com/preservim/tagbar' " Tagbar for code navigation
Plug 'https://github.com/terryma/vim-multiple-cursors' " CTRL + N for multiple cursors
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } } " Fuzzy finder binary
Plug 'junegunn/fzf.vim' " Fuzzy finder commands (:Files, :Rg)
Plug 'tpope/vim-fugitive' " Git integration
Plug 'nvim-lua/plenary.nvim' " Dependency for gitsigns
Plug 'lewis6991/gitsigns.nvim' " Git signs in gutter
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'} " Better syntax highlighting
Plug 'folke/which-key.nvim' " Keybinding helper
Plug 'ggandor/leap.nvim' " Fast jump motions
Plug 'akinsho/toggleterm.nvim' " Easy terminal toggle
Plug 'github/copilot.vim' " GitHub Copilot for Neovim

" Language/Tool-Specific Plugins
Plug 'neoclide/coc.nvim', {'do': 'yarn install --frozen-lockfile'} " Auto Completion
let g:coc_global_extensions = ['coc-clangd', 'coc-python']

" Optional Utilities
Plug 'jiangmiao/auto-pairs' " Auto-close ( [ {

set encoding=UTF-8

call plug#end()

lua << EOF
local ok_gitsigns, gitsigns = pcall(require, 'gitsigns')
if ok_gitsigns then
    gitsigns.setup()
end

local ok_which_key, which_key = pcall(require, 'which-key')
if ok_which_key then
    which_key.setup({})
end

local ok_treesitter, treesitter = pcall(require, 'nvim-treesitter.configs')
if ok_treesitter then
    local parser_dir = vim.fn.stdpath('config') .. '/parser'
    vim.fn.mkdir(parser_dir, 'p')
    vim.opt.runtimepath:append(parser_dir)

    treesitter.setup({
        parser_install_dir = parser_dir,
        compilers = { 'gcc' },
        ensure_installed = { 'c', 'cpp' },
        highlight = {
            enable = true,
            additional_vim_regex_highlighting = true,
        },
    })
end

local ok_toggleterm, toggleterm = pcall(require, 'toggleterm')
if ok_toggleterm then
    toggleterm.setup({
        open_mapping = [[<F7>]],
        direction = 'float',
        shade_terminals = true,
        shell = 'cmd.exe',
        on_open = function(term)
            vim.keymap.set('t', '<F7>', '<Cmd>ToggleTerm<CR>', { buffer = term.bufnr, silent = true })
            vim.keymap.set('t', '<C-q>', [[<C-\\><C-n>]], { buffer = term.bufnr, silent = true })
        end,
    })
end

local ok_leap, leap = pcall(require, 'leap')
if ok_leap then
    leap.create_default_mappings()
end
EOF

" Key Mappings
let mapleader = " "
nnoremap <C-f> :NERDTreeFocus<CR>
nnoremap <C-n> :NERDTree<CR>
nnoremap <C-t> :NERDTreeToggle<CR>
nnoremap <C-l> :call CocActionAsync('jumpDefinition')<CR>
nnoremap <silent> [g <Plug>(coc-diagnostic-prev)
nnoremap <silent> ]g <Plug>(coc-diagnostic-next)
nnoremap <silent> K :call CocActionAsync('doHover')<CR>
nnoremap <leader>e :call CocAction('diagnosticInfo')<CR>
nnoremap <leader>ch :CocCommand clangd.switchSourceHeader<CR>
nmap <F8> :TagbarToggle<CR>
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :GFiles<CR>
nnoremap <leader>fs :Rg<CR>
nnoremap <leader>gs :Git<CR>
nnoremap <leader>gb :Git blame<CR>
nnoremap <leader>tt :ToggleTerm<CR>
nnoremap <F7> :ToggleTerm<CR>
tnoremap <Esc> <C-\\><C-n>
tnoremap <leader>tt <Cmd>ToggleTerm<CR>
tnoremap <F7> <Cmd>ToggleTerm<CR>
tnoremap <C-q> <C-\\><C-n>
nnoremap <leader>jd <Plug>(leap-forward-to)
nnoremap <leader>jw <Plug>(leap-from-window)

" Confirm Coc completion with Enter when popup menu is visible.
inoremap <silent><expr> <CR> coc#pum#visible()
    \ ? coc#pum#confirm()
    \ : "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

" Copilot mappings (keep Tab behavior unchanged)
let g:copilot_no_tab_map = v:true
imap <C-j> <Plug>(copilot-next)
imap <C-k> <Plug>(copilot-previous)
imap <C-a> <Plug>(copilot-accept-word)
imap <C-l> <Plug>(copilot-accept-line)

" UI Configurations
:set completeopt-=preview " For No Previews
:colorscheme jellybeans
let g:NERDTreeDirArrowCollapsible="~"

" Airline Config
let g:airline_powerline_fonts = 1
if !exists('g:airline_symbols')
    let g:airline_symbols = {}
endif

let g:airline_left_sep = ''
let g:airline_left_alt_sep = ''
let g:airline_right_sep = ''
let g:airline_right_alt_sep = ''
let g:airline_symbols.branch = ''
let g:airline_symbols.readonly = ''
let g:airline_symbols.linenr = ''

" Enable transparent background
highlight Normal guibg=none
highlight NonText guibg=none
highlight Normal ctermbg=none
highlight NonText ctermbg=none
highlight LineNr guibg=NONE

" Clipboard Configuration
set clipboard+=unnamedplus

" Start NERDTree and leave the cursor in it.
autocmd VimEnter * NERDTree | wincmd p

" Exit Vim if NERDTree is the only window remaining in the only tab.
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | call feedkeys(":quit\<CR>:\<BS>") | endif

" Keep C++ headers in cpp mode for consistent clangd diagnostics/highlighting.
autocmd BufRead,BufNewFile *.h,*.hpp,*.hh,*.hxx set filetype=cpp
