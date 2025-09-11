return {
	{
		"mrcjkb/rustaceanvim",
		lazy = false,
		keys = {
			{ "<leader>ca", function() vim.cmd.RustLsp("codeAction") end, ft = "rust" },
		},
		init = function()
			vim.g.rustaceanvim = {
				server = {
					default_settings = {
						['rust-analyzer'] = {
							cargo = { features = "all" },
						},
					},
				},
			}
		end
	},
}
