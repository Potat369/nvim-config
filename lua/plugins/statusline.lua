local function fmt()
	return vim.fn.line(".") .. ":" .. vim.fn.charcol(".")
end

return {
	"nvim-lualine/lualine.nvim",
	opts = {
		options = {
			component_separators = {
				left = "",
				right = "",
			},
			section_separators = "",
		},
		sections = {
			lualine_a = {
				{
					"mode",
					fmt = function(mode)
						return mode:sub(1, 1)
					end,
				},
			},
			lualine_b = {
				{ "branch", icon = "" },
				"diff",
				"diagnostics",
			},
			lualine_x = { "filetype" },
			lualine_z = { { "location", fmt = fmt } },
		},
		inactive_sections = {
			lualine_x = { { "location", fmt = fmt } },
		},
	},
}
