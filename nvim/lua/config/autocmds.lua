local group = vim.api.nvim_create_augroup("user_config", { clear = true })
local autocmd = vim.api.nvim_create_autocmd

autocmd("TextYankPost", {
  group = group,
  desc = "Destaca o texto copiado",
  callback = function() vim.hl.on_yank() end,
})

autocmd("FileType", {
  group = group,
  desc = "Liga o treesitter quando existe parser para a linguagem",
  callback = function(event) pcall(vim.treesitter.start, event.buf) end,
})

autocmd("BufReadPost", {
  group = group,
  desc = "Volta para a última posição do cursor",
  callback = function(event)
    local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(event.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

autocmd("TermOpen", {
  group = group,
  desc = "Terminal limpo, fecha com q",
  callback = function(event)
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
    vim.keymap.set("n", "q", "<cmd>bdelete!<cr>", { buffer = event.buf, desc = "Fechar terminal" })
  end,
})
