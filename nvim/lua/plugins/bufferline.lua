return {
	"akinsho/bufferline.nvim",
	version = "*",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	event = "VeryLazy",
	keys = {
		-- Jump to a buffer by pressing the letter shown on its tab.
		{ "<leader>bp", "<cmd>BufferLinePick<cr>", desc = "Pick buffer" },
	},
	opts = {
		options = {
			-- Show error/warning counts from the LSP on each tab.
			diagnostics = "nvim_lsp",
			-- Thin separators between tabs instead of heavy blocks.
			separator_style = "thin",
		},
	},
}
