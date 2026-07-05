-- Window management: splits and navigation between them.
--
-- Mental model:
--   - buffer = a file open in memory (may not even be visible on screen)
--   - window/split = a visible "slot" on screen showing a buffer
--   - tab = a full layout of splits (not used here, see chat for why)
--
-- To compare two files side by side: open one, split, open the second one
-- in the new split. Both stay visible at the same time.

local map = vim.keymap.set

----------------------------------------------------------------
-- Create splits
----------------------------------------------------------------
-- <leader>sv -> vertical split (side by side) — the classic for comparing two files
-- <leader>sh -> horizontal split (top/bottom)
map("n", "<leader>sv", "<cmd>vsplit<cr>", { desc = "Vertical split" })
map("n", "<leader>sh", "<cmd>split<cr>", { desc = "Horizontal split" })
map("n", "<leader>sc", "<cmd>close<cr>", { desc = "Close current split" })
map("n", "<leader>so", "<cmd>only<cr>", { desc = "Close all other splits" })

----------------------------------------------------------------
-- Move between splits
----------------------------------------------------------------
-- Ctrl+h/j/k/l moves focus to the split on the left/down/up/right.
map("n", "<C-h>", "<C-w>h", { desc = "Go to left split" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to split below" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to split above" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right split" })

----------------------------------------------------------------
-- Resize splits
----------------------------------------------------------------
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase split height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease split height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease split width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase split width" })

----------------------------------------------------------------
-- Buffers (files already open, visible or not)
----------------------------------------------------------------
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Close current buffer" })
