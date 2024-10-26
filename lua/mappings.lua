-- mappings.lua
require "nvchad.mappings"

local map = vim.keymap.set

map("n", "<leader>de", function()
    vim.diagnostic.open_float(nil, { focusable = false })
end, { desc = "Show line diagnostics" })

-- centering the screen
map("n", "<C-D>", "<C-D>zz", { noremap = true, silent = true })
map("n", "<C-U>", "<C-U>zz", { noremap = true, silent = true })

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Copilot Mapping
-- Accept using Ctrl + l
map("i", "<C-l>", function()
    vim.fn.feedkeys(vim.fn["copilot#Accept"](), "")
end, { desc = "Copilot Accept", replace_keycodes = true, nowait = true, silent = true, expr = true, noremap = true })
