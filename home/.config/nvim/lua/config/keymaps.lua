-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Quick Open (Ctrl+P) & Global Search (Ctrl+Shift+F) using LazyVim's default picker
map("n", "<C-p>", "<leader><space>", { remap = true, desc = "Find Files (VS Code style)" })
map("n", "<C-S-f>", "<leader>/", { remap = true, desc = "Grep Project (VS Code style)" })

-- Command Palette (Ctrl+Shift+P)
map("n", "<C-S-p>", "<leader>sk", { remap = true, desc = "Command / Keymap Palette" })

-- Toggle File Explorer (Ctrl+B)
map("n", "<C-b>", "<leader>e", { remap = true, desc = "Toggle Explorer" })

-- Toggle Comment (Ctrl+/) — terminals usually interpret Ctrl+/ as <C-_>
map("n", "<C-_>", "gcc", { remap = true, desc = "Toggle Comment" })
map("v", "<C-_>", "gc", { remap = true, desc = "Toggle Comment" })

-- Move Lines Up/Down (Alt+Up / Alt+Down)
map("n", "<A-Down>", "<cmd>m .+1<cr>==", { desc = "Move Line Down" })
map("n", "<A-Up>", "<cmd>m .-2<cr>==", { desc = "Move Line Up" })
map("i", "<A-Down>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Line Down" })
map("i", "<A-Up>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Line Up" })
map("v", "<A-Down>", ":m '>+1<cr>gv=gv", { desc = "Move Selection Down" })
map("v", "<A-Up>", ":m '<-2<cr>gv=gv", { desc = "Move Selection Up" })

-- Undo in Insert & Normal Mode (Ctrl+Z)
map({ "n", "i" }, "<C-z>", "<cmd>undo<cr>", { desc = "Undo" })

-- Multi-cursor next match (Ctrl+D) — requires vim-visual-multi plugin if desired,
-- otherwise maps to LazyVim's built-in incremental selection or flash jump
-- Copy to system clipboard in Visual mode
vim.keymap.set('v', '<C-c>', '"+y', { desc = 'Copy to system clipboard' })

-- Cut to system clipboard in Visual mode
vim.keymap.set('v', '<C-x>', '"+d', { desc = 'Cut to system clipboard' })

-- Paste from system clipboard in Insert mode (raw, without auto-indent glitches)
vim.keymap.set('i', '<C-v>', '<C-r><C-o>+', { desc = 'Paste from system clipboard' })

-- Paste from system clipboard in Command-line mode (e.g., when searching with / or typing :)
vim.keymap.set('c', '<C-v>', '<C-r>+', { desc = 'Paste in command line' })

-- Paste from system clipboard in Visual mode (replaces selection without overwriting clipboard)
vim.keymap.set('v', '<C-v>', '"_d"+P', { desc = 'Paste over selection' })
