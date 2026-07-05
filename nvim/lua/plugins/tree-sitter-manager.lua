return {
	"romus204/tree-sitter-manager.nvim",
	lazy = false,
	opts = {
		-- install a parser automatically the first time you open a filetype
		-- that needs one, instead of maintaining a fixed ensure_installed list
		auto_install = true,
		-- c, lua, markdown, query, vim, vimdoc ship built into Neovim already
		-- (see :checkhealth nvim-treesitter from earlier today) — no need to
		-- re-fetch/manage them here
		noauto_install = { "c", "lua", "markdown", "markdown_inline", "query", "vim", "vimdoc" },
		highlight = true,
	},
}
