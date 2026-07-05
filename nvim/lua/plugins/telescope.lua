return {
	"nvim-telescope/telescope.nvim",
	tag = "v0.2.1",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			-- compiles the native C matcher the first time it's installed
			build = "make",
		},
	},
	cmd = "Telescope",
	keys = {
		{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
		{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Search text in project" },
		{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Search open buffers" },
		{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Search Neovim help" },
		{ "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
	},
	config = function()
		local telescope = require("telescope")

		telescope.setup({
			defaults = {
				-- skip noise from .git, node_modules, and Terraform's local
				-- provider cache when searching
				file_ignore_patterns = { "%.git/", "node_modules/", "%.terraform/" },
			},
		})

		-- enable the native C matcher, faster than the pure-Lua fuzzy finder
		telescope.load_extension("fzf")
	end,
}
