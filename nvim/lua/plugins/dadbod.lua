return {
	"kristijanhusak/vim-dadbod-ui",
	dependencies = {
		{ "tpope/vim-dadbod", lazy = true },
		{
			"kristijanhusak/vim-dadbod-completion",
			ft = { "sql", "mysql", "plsql" },
			lazy = true,
		},
	},
	cmd = { "DBUI", "DBUIToggle", "DBUIAddConnection", "DBUIFindBuffer" },
	init = function()
		vim.g.db_ui_use_nerd_fonts = 1
		vim.g.db_ui_save_location = vim.fn.stdpath("data") .. "/db_ui"
		vim.g.db_ui_winwidth = 35
		vim.g.db_ui_show_help = 0
		-- Don't run a query when saving its buffer with :w; only <leader>S
		-- executes it, so a DELETE/UPDATE is never fired by accident.
		vim.g.db_ui_execute_on_save = 0
	end,
	keys = {
		{
			"<leader>db",
			function()
				-- Tabs opened by this mapping are tagged, so the toggle works
				-- even if the drawer window itself was closed with "q".
				if vim.t.dbui_tab then
					vim.cmd("tabclose")
					return
				end
				vim.cmd("tabnew")
				vim.t.dbui_tab = true
				vim.cmd("DBUI")
			end,
			desc = "Toggle Database UI",
		},
	},
}
