-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- close the current buffer (keeps the window layout); replaces Q's "replay last macro" (@@ still does that)
vim.keymap.set("n", "Q", function()
  Snacks.bufdelete()
end, { desc = "Delete Buffer" })

-- <leader>p finds files; <leader><space> (LazyVim's default: find files) searches file names and
-- contents at once: as you type, fd matches names and rg matches contents, names listed first.
-- Both search from the project root, like LazyVim's <leader>ff and <leader>/
vim.keymap.set("n", "<leader>p", LazyVim.pick("files"), { desc = "Find Files (Root Dir)" })
vim.keymap.set("n", "<leader><space>", function()
  Snacks.picker.pick({ title = "Files and Grep", multi = { "files", "grep" }, live = true, cwd = LazyVim.root() })
end, { desc = "Find Files and Grep (Root Dir)" })
