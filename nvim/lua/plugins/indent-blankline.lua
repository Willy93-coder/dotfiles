return {
	"lukas-reineke/indent-blankline.nvim",
	main = "ibl",
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		-- Thin vertical line for each indentation level.
		indent = { char = "│" },
		scope = {
			enabled = true,
			-- Don't underline the first and last line of the block.
			show_start = false,
			show_end = false,
		},
		exclude = { filetypes = { "markdown", "text" } },
	},
}
