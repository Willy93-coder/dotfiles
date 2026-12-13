return {
	"fraeso/xcodedark.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("xcodedark").setup({
			transparent = true,
			color_overrides = { comment = "#9aa7b8" },
			integrations = {
				telescope = true,
				nvim_tree = true,
				gitsigns = true,
				bufferline = true,
				incline = true,
				lazygit = true,
				which_key = true,
				notify = true,
				snacks = true,
				blink = true,
			},
			terminal_colors = true,
		})
		vim.cmd.colorscheme("xcodedark")

		-- Selection: darker bluish background so comments stay readable
		vim.api.nvim_set_hl(0, "Visual", { bg = "#263149" })
		-- Subtle selection in nvim-tree instead of the strong pink
		vim.api.nvim_set_hl(0, "NvimTreeCursorLine", { bg = "#2c3445" })

		-- Floating windows: opaque background, same border/title colors Telescope uses
		local function hl_fg(name, fallback)
			local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
			return hl.fg or fallback
		end
		local float_bg = "#1a1f2b"
		local border_fg = hl_fg("TelescopeBorder", 0x4EB0CC)
		local title_fg = hl_fg("TelescopeResultsTitle", 0xB4A0F0)
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = float_bg })
		vim.api.nvim_set_hl(0, "FloatBorder", { fg = border_fg, bg = float_bg })
		vim.api.nvim_set_hl(0, "FloatTitle", { fg = title_fg, bg = float_bg })

		-- Telescope: opaque panels and borders
		for _, name in ipairs({
			"TelescopeNormal",
			"TelescopePromptNormal",
			"TelescopeResultsNormal",
			"TelescopePreviewNormal",
		}) do
			vim.api.nvim_set_hl(0, name, { bg = float_bg })
		end
		for _, name in ipairs({
			"TelescopeBorder",
			"TelescopePromptBorder",
			"TelescopeResultsBorder",
			"TelescopePreviewBorder",
		}) do
			vim.api.nvim_set_hl(0, name, { fg = border_fg, bg = float_bg })
		end

		-- which-key: same opaque panel and cyan border as the other floats
		vim.api.nvim_set_hl(0, "WhichKeyNormal", { bg = float_bg })
		vim.api.nvim_set_hl(0, "WhichKeyBorder", { fg = border_fg, bg = float_bg })
		vim.api.nvim_set_hl(0, "WhichKeyTitle", { fg = title_fg, bg = float_bg })

		-- blink.cmp: selected row like the reference (muted purple, normal text)
		-- and a pink scrollbar thumb
		vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { bg = "#34324a" })
		vim.api.nvim_set_hl(0, "BlinkCmpScrollBarThumb", { bg = "#ff7ab2" })
		vim.api.nvim_set_hl(0, "BlinkCmpScrollBarGutter", { bg = float_bg })

		-- The lilac strip behind the kind icons comes from PmenuKind (BlinkCmpKind links to it)
		local pmenu_kind = vim.api.nvim_get_hl(0, { name = "PmenuKind", link = false })
		vim.api.nvim_set_hl(0, "PmenuKind", { fg = pmenu_kind.fg, bg = "NONE" })
		local pmenu_kind_sel = vim.api.nvim_get_hl(0, { name = "PmenuKindSel", link = false })
		vim.api.nvim_set_hl(0, "PmenuKindSel", { fg = pmenu_kind_sel.fg, bg = "NONE" })

		-- blink.cmp docs: dim separator on the same background as the float
		vim.api.nvim_set_hl(0, "BlinkCmpDoc", { bg = float_bg })
		vim.api.nvim_set_hl(0, "BlinkCmpDocSeparator", { fg = "#e6e6e6", bg = float_bg })

		-- nvim-tree folders: cyan
		for _, name in ipairs({
			"NvimTreeFolderName",
			"NvimTreeOpenedFolderName",
			"NvimTreeEmptyFolderName",
			"NvimTreeFolderIcon",
		}) do
			vim.api.nvim_set_hl(0, name, { fg = "#4EB0CC" })
		end

		-- Cursor: light block, hidden inside nvim-tree
		vim.api.nvim_set_hl(0, "CursorInsert", { fg = "#1a1b21", bg = "#e6e6e6" })
		vim.api.nvim_set_hl(0, "CursorReplace", { fg = "#1a1b21", bg = "#e6e6e6" })
		vim.api.nvim_set_hl(0, "CursorVisual", { fg = "#1a1b21", bg = "#e6e6e6" })
		vim.o.guicursor =
			"n-v-c-sm:block-Cursor,i-ci-ve:ver25-CursorInsert,r-cr-o:hor20-CursorReplace,v:block-CursorVisual"

		local function set_cursor_blend(blend)
			vim.api.nvim_set_hl(0, "Cursor", { fg = "#1a1b21", bg = "#e6e6e6", blend = blend })
		end
		local function update_cursor()
			set_cursor_blend(vim.bo.filetype == "NvimTree" and 100 or 0)
		end
		vim.api.nvim_create_autocmd({ "BufEnter", "BufWinEnter", "WinEnter", "FileType", "VimEnter", "ColorScheme" }, {
			callback = function()
				vim.schedule(update_cursor)
			end,
		})
	end,
}
