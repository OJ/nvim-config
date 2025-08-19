return {
	{
		"jeetsukumaran/vim-buffergator",
		lazy = false,
	},
	{
		"nvim-lua/plenary.nvim",
		lazy = false,
	},
	{
		"fugalh/desert.vim",
		lazy = false,
		config = function()
			vim.cmd([[colorscheme desert]])
		end,
	},
	{
		"nvim-telescope/telescope.nvim",
		lazy = false,
	},
}
