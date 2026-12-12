return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		-- Also colour the line number of changed lines, not only the sign.
		numhl = true,
		-- Skip files longer than this many lines to avoid slowdowns.
		max_file_length = 10000,
		-- Called for every buffer inside a git repo; keymaps are local to it.
		on_attach = function(bufnr)
			local gs = require("gitsigns")
			-- Show the diff of the hunk under the cursor in a floating window.
			vim.keymap.set("n", "<leader>gp", gs.preview_hunk, { buffer = bufnr, desc = "Git: preview hunk" })
			-- Show who last changed the current line, and in which commit.
			vim.keymap.set("n", "<leader>gb", function()
				gs.blame_line({ full = true })
			end, { buffer = bufnr, desc = "Git: blame line" })
		end,
	},
}
