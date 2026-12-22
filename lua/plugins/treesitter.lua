return {
	{
		"nvim-treesitter/nvim-treesitter-context",
		opts = {
			multiwindow = true,
			max_lines = 1,
			multiline_threshold = 1,
		},
	},
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
		opts = {
			install_dir = vim.fs.joinpath(vim.fn.stdpath("data"), "/treesitter"),
		},
		config = function()
			local treesitter = require("nvim-treesitter")
			local installed = treesitter.get_installed()
			local available = treesitter.get_available()

			-- Auto install
			vim.api.nvim_create_autocmd("FileType", {
				group = vim.api.nvim_create_augroup("treesitter-start", {
					clear = true,
				}),
				callback = function(ctx)
					local ft = vim.treesitter.language.get_lang(vim.bo[ctx.buf].filetype)

					if vim.list_contains(installed, ft) then
						vim.treesitter.start(ctx.buf, ft)
					elseif vim.list_contains(available, ft) then
						treesitter.install(ft):await(function()
							vim.treesitter.start(ctx.buf, ft)
							table.insert(installed, ft)
						end)
					end
				end,
			})
		end,
	},
}
