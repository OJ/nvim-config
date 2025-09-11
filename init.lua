-- leader setup
vim.g.mapleader = ','
vim.g.maplocalleader = ','
vim.g.have_nerd_font = true
vim.g.airline_powerline_fonts = true

-- standard vim options that make me sane
vim.opt.backspace = 'indent,eol,start'
vim.opt.confirm = true
vim.opt.cursorline = true
vim.opt.encoding = 'utf-8'
vim.opt.foldenable = true
vim.opt.formatoptions = 'qrnl'
vim.opt.hidden = true
vim.opt.history = 1000
vim.opt.hlsearch = true
vim.opt.lbr = true
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.number = true
vim.opt.ruler = true
vim.opt.scrolloff = 5
vim.opt.showmatch = true
vim.opt.showmode = false
vim.opt.smartcase = true
vim.opt.smarttab = true
vim.opt.smartindent = true
vim.opt.sw = 4
vim.opt.termguicolors = true
vim.opt.title = true
vim.opt.ts = 4
vim.opt.ttyfast = true
vim.opt.wildmenu = true
vim.opt.wildmode = 'longest,full'
vim.opt.guifont = 'CaskaydiaCove Nerd Font'

-- clear highlight search by pressing ESC in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Use CTRL+<hjkl> to move between splits
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { silent = true, desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { silent = true, desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { silent = true, desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { silent = true, desc = 'Move focus to the upper window' })

-- use sane regex by default
-- might remove this, but not sure
vim.keymap.set('n', '/', '/\\v', { noremap = true })
vim.keymap.set('v', '/', '/\\v', { noremap = true })
vim.keymap.set('n', '?', '?\\v', { noremap = true })
vim.keymap.set('v', '?', '?\\v', { noremap = true })

-- buffergator shortcuts
vim.keymap.set('n', '<Leader>b', ':BuffergatorOpen<CR>', { noremap = true })
vim.keymap.set('n', '<Leader>B', ':BuffergatorClose<CR>', { noremap = true })

-- buffer movement
vim.keymap.set('n', '<Leader>.', ':bnext<CR>', { silent = true })
vim.keymap.set('n', '<Leader>m', ':bprev<CR>', { silent = true })

-- spelling
vim.keymap.set('n', '<F6>', '<Esc>:setlocal spell spelllang=en_au<CR>', { silent = true })
vim.keymap.set('n', '<F7>', '<Esc>:setlocal spell nospell<CR>', { silent = true })

-- fix up the wildignore
vim.opt.wildignore = { '.svn','.git','.hg','*.o','*.a','*.obj','*.class','*.mo','*.ls','*.lo','*.so','*.swp','*~','*.*~','*.rbc','*.rbo','*.gem','._*','*.beam','*/deps/*','*.zip','*.tar','*.tar.gz','*.tar.bz2','*.tar.bzip','*.rar','*.7z','*/vendor/gems/*','*/vendor/cache/*','*/bundle/*','*/.sass-cashe/*', '*/cache/*', '*/tmp/*' }

-- Load plugins
require('config.lazy')

-- Buffergator stuff
vim.g.buffergator_suppress_keymaps = true
vim.g.buffergator_viewport_split_policy = 't'
vim.g.buffergator_split_size = 8
vim.g.buffergator_sort_regime = 'mru'

-- Airline stuff
vim.g.airline_theme = 'wombat'

-- Telescope stuff
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<Leader>t', builtin.find_files, {})
vim.keymap.set('n', '<Leader>g', builtin.live_grep, {})
--vim.keymap.set('n', '<Leader>fb', builtin.buffers, {})
--vim.keymap.set('n', '<Leader>fh', builtin.help_tags, {})

-- Neovide additions
vim.g.neovide_cursor_animate_command_line = false
vim.g.neovide_cursor_animation_length = 0

-- last minute tweaks
vim.cmd('colorscheme desert')

-- return to the same spot you last edited like any sane person
vim.api.nvim_create_autocmd('BufReadPost', {
  group = vim.g.event,
  callback = function(args)
    local valid_line = vim.fn.line([['"]]) >= 1 and vim.fn.line([['"]]) < vim.fn.line('$')
    local not_commit = vim.b[args.buf].filetype ~= 'commit'

    if valid_line and not_commit then
      vim.cmd([[normal! g`"]])
    end
  end,
})

--require("mason").setup()
--require("mason-lspconfig").setup()
--local rt = require("rust-tools")
--rt.setup({
--	server = {
--		on_attach = function(_, bufnr)
--			vim.keymap.set("n", "<C-space>", rt.hover_actions.hover_actions, { buffer = bufnr })
--			vim.keymap.set("n", "<Leader>a", rt.code_action_group.code_action_group, { buffer = bufnr })
--		end,
--	},
--})
local cmp = require("cmp")
cmp.setup({
	snippet = {
		expand = function(args)
			vim.fn["vsnip#anonymous"](args.body)
		end,
	},
	mapping = {
		['<C-p>'] = cmp.mapping.select_prev_item(),
		['<C-n>'] = cmp.mapping.select_next_item(),
		['<S-Tab>'] = cmp.mapping.select_prev_item(),
		['<Tab>'] = cmp.mapping.select_next_item(),
		['<C-S-f>'] = cmp.mapping.scroll_docs(-4),
		['<C-f>'] = cmp.mapping.scroll_docs(4),
		['<C-Space>'] = cmp.mapping.complete(),
		['<C-e>'] = cmp.mapping.close(),
		['<CR>'] = cmp.mapping.confirm({
			behavior = cmp.ConfirmBehavior.Insert,
			select = true,
		}),
	},
	sources = {
		{ name = 'path' },
		{ name = 'nvim_lsp', keyword_length = 3 },
		{ name = 'nvim_lsp_signature_help' },
		{ name = 'nvim_lua', keyword_length = 2 },
		{ name = 'buffer', keyword_length = 2 },
		{ name = 'vsnip', keyword_length = 2 },
		{ name = 'calc' },
	},
	window = {
		completion = cmp.config.window.bordered(),
		documentation = cmp.config.window.bordered(),
	},
	formatting = {
		fields = { 'menu', 'abbr', 'kind' },
		--format = function(entry, item)
		--end
	},
	-- maybe continue working this from here:
	--https://rsdlt.github.io/posts/rust-nvim-ide-guide-walkthrough-development-debug/
})

