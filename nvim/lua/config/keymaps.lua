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

-- Substituir no arquivo: abre o comando preenchido, é só digitar o texto novo.
local function substitute(pattern)
  local left = vim.keycode("<Left><Left><Left>")
  vim.api.nvim_feedkeys(":%s/" .. pattern .. "//gc" .. left, "n", false)
end

map("n", "<leader>r", function()
  local word = vim.fn.expand("<cword>")
  if word ~= "" then
    substitute([[\V\<]] .. vim.fn.escape(word, [[/\]]) .. [[\>]])
  end
end, { desc = "Substituir palavra no arquivo" })

map("x", "<leader>r", function()
  local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })
  vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false)
  local escaped = vim.tbl_map(function(line) return vim.fn.escape(line, [[/\]]) end, lines)
  substitute([[\V]] .. table.concat(escaped, [[\n]]))
end, { desc = "Substituir seleção no arquivo" })
