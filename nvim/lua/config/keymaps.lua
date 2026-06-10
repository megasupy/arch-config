-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("v", "<leader>cd", function()
	local start_pos = vim.fn.getpos("'<")[2]
	local end_pos = vim.fn.getpos("'>")[2]
	vim.cmd(string.format("%d,%dCopilotChat", start_pos, end_pos))
end, { desc = "Send Selection to Copilot Chat" })

for i = 1, 9 do
	vim.keymap.set("n", "<leader>b" .. i, ":BufferLineGoToBuffer " .. i .. "<CR>", { noremap = true, silent = true })
end

vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { noremap = true, silent = true })


