return {
	"nvim-tree/nvim-tree.lua",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		vim.g.loaded_netrw = 1
		vim.g.loaded_netrwPlugin = 1

		vim.keymap.set("n", "<c-e>", "<cmd>NvimTreeToggle<cr>")
		local nvimtree = require("nvim-tree")
		nvimtree.setup({
			sort_by = "case_sensitive",
			actions = {
				open_file = { quit_on_open = true },
			},
			update_focused_file = {
				enable = true,
				update_cwd = true,
			},
			view = {
				adaptive_size = true,
				side = "right",
			},
			filters = {
				dotfiles = false,
				git_ignored = false,
				custom = { "^\\.git$" },
			},
			renderer = {
				-- Hide the root folder row at the top of the tree
				root_folder_label = false,
				-- Colour the file name by git status, like the VSCode explorer.
				highlight_git = "name",
				icons = {
					-- Put the status letter at the right edge of the row.
					git_placement = "right_align",
					glyphs = {
						git = {
							unstaged = "M", -- modified
							staged = "A", -- added to the index
							unmerged = "C", -- conflict
							renamed = "R",
							untracked = "U",
							deleted = "D",
							-- Ignored files are only dimmed, no letter.
							ignored = "",
						},
					},
				},
			},
			git = {
				enable = true,
			},
			log = {
				enable = true,
				types = {
					diagnostics = true,
				},
			},
			diagnostics = {
				enable = true,
				show_on_dirs = false,
				debounce_delay = 50,
				icons = {
					hint = "",
					info = "",
					warning = "",
					error = "",
				},
			},
			on_attach = function(bufnr)
				local api = require("nvim-tree.api")
				api.map.on_attach.default(bufnr)

				vim.keymap.set(
					"n",
					"<c-e>",
					"<cmd>NvimTreeToggle<cr>",
					{ desc = "toggle", buffer = bufnr, noremap = true, silent = true, nowait = true }
				)
			end,
		})
	end,
}
