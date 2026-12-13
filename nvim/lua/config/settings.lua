-- Leader Key
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Line numbers
vim.o.number = true
vim.o.relativenumber = true

-- Auto-indent behavior on Enter / opening braces.
-- Tab width / spaces-vs-tabs is handled automatically per-file by
-- vim-sleuth, and overridden by a project's .editorconfig if present.
vim.o.smartindent = true
vim.o.autoindent = true

-- Always reserve space for the sign column (diagnostics/git icons), so
-- the code doesn't shift sideways when the first sign appears/disappears
-- on a line — same kind of jump we fixed with indentation earlier.
vim.o.signcolumn = "yes"

-- Don't wrap long lines visually; scroll horizontally instead. Long YAML
-- lists/arrays (Ansible, GitHub Actions) read better this way.
vim.o.wrap = false

-- Keep a margin of visible lines above/below the cursor when scrolling,
-- so you don't lose context at the edges of the screen.
vim.o.scrolloff = 8

-- By default Neovim resizes all windows to equal sizes whenever one is
-- opened or closed. Disable that so existing windows keep their size,
-- e.g. the dadbod-ui drawer stays at its configured width instead of
-- stretching to half the screen when a query buffer opens.
vim.o.equalalways = false

-- Default border style for floating windows (LSP hover, diagnostics,
-- completion docs...). Plugins that define their own border keep it.
vim.o.winborder = "rounded"

-- Hide the "~" markers Neovim draws on lines past the end of a buffer.
-- Use :append so the other fillchars defaults (folds, separators...)
-- are kept; assigning the option directly would reset them.
vim.opt.fillchars:append({ eob = " " })

-- Case-insensitive search by default, but case-sensitive if you type any
-- uppercase letter in the search pattern yourself.
vim.o.ignorecase = true
vim.o.smartcase = true

-- Use the system clipboard for yank/paste, so copying in Neovim works
-- directly with other apps without needing "+y / "+p explicitly.
vim.o.clipboard = "unnamedplus"

-- Persistent undo history across sessions — close Neovim, reopen it days
-- later, and you can still undo changes from the previous session.
vim.o.undofile = true

-- Read .editorconfig files automatically if present in a project.
vim.g.editorconfig = true

-- Don't auto-continue comments (with -- or //) when pressing Enter or o/O
-- on a comment line. The default Vim behavior does this via formatoptions,
-- but it's more annoying than helpful in practice.
vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function()
		vim.opt.formatoptions:remove({ "r", "o" })
	end,
})
