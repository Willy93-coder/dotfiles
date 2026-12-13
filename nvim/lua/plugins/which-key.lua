return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		icons = {
			group = " + ",
			keys = {
				-- Backspace icon plus a trailing space so it doesn't touch "back".
				BS = "\u{f006e} ",
			},
		},
		-- Names shown for each prefix group in the popup.
		spec = {
			{ "<leader>g", group = "git" },
			{ "<leader>d", group = "database" },
			{ "<leader>b", group = "buffer" },
			{ "<leader>s", group = "search" },
			{ "<leader>c", group = "code" },
			{ "<leader>r", group = "rename", icon = { icon = "✎ ", color = "cyan" } },
		},
		win = {
			border = "rounded",
			padding = { 1, 2 }, -- breathing room inside the panel
		},
	},
	keys = {
		-- Show only the keymaps that apply to the current buffer
		-- (e.g. the gitsigns or dadbod ones).
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer local keymaps",
		},
	},
}
