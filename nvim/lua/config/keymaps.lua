local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<cr>")
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Salvar" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Sair" })
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Diagnóstico da linha" })

-- Navegação entre janelas
for _, key in ipairs({ "h", "j", "k", "l" }) do
  map("n", "<C-" .. key .. ">", "<C-w>" .. key, { desc = "Janela " .. key })
end

-- Mantém a seleção ao indentar
map("v", "<", "<gv")
map("v", ">", ">gv")
