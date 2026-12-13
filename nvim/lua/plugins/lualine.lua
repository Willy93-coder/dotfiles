return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local theme = require("lualine.themes.auto")

		-- Subtle bluish-gray bar so the middle sections are visible but quiet.
		-- "a" (mode pill) keeps its color.
		local bar_bg = "#1c212c"
		for _, mode in pairs(theme) do
			for _, section in ipairs({ "b", "c" }) do
				if mode[section] then
					mode[section] = { fg = mode[section].fg, bg = bar_bg }
				end
			end
		end

		require("lualine").setup({
			options = {
				theme = theme,
				globalstatus = true,
				component_separators = { left = "\u{e0b1}", right = "\u{e0b3}" },
				section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" },
			},
			sections = {
				-- Only the filetype: drops "utf-8" and the fileformat icon.
				lualine_x = { "filetype" },
			},
		})
	end,
}
