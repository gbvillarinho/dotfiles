-- Go usa tabs, e o gofumpt formata ao salvar.
vim.bo.expandtab = false
vim.bo.tabstop = 4
vim.bo.shiftwidth = 4
vim.opt_local.listchars:append({ tab = "  " })

local map = function(mode, lhs, rhs, desc, opts)
  vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", { buffer = true, desc = desc }, opts or {}))
end

---Roda um comando num terminal embaixo, a partir da pasta do arquivo atual.
---@param cmd string
local function run(cmd)
  local dir = vim.fn.shellescape(vim.fn.expand("%:p:h"))
  vim.cmd("botright 15split | terminal cd " .. dir .. " && " .. cmd)
end

local function test_under_cursor()
  local line = vim.fn.search([[^func \(Test\|Benchmark\|Fuzz\)\w*(]], "bcnW")
  if line == 0 then
    return vim.notify("Nenhum teste acima do cursor", vim.log.levels.WARN)
  end
  local name = vim.fn.getline(line):match("^func%s+([%w_]+)")
  run(("go test -v -run '^%s$' ."):format(name))
end

map("n", "<leader>gr", function() run("go run .") end, "go run")
map("n", "<leader>gb", function() run("go build ./...") end, "go build")
map("n", "<leader>gt", function() run("go test ./...") end, "go test (tudo)")
map("n", "<leader>gT", test_under_cursor, "go test (teste do cursor)")
map("n", "<leader>gm", function() run("go mod tidy") end, "go mod tidy")

-- Insere um bloco `if err != nil` abaixo da linha atual.
map("i", "<Plug>(go-iferr)", function()
  vim.snippet.expand("if err != nil {\n\treturn ${1:err}\n}")
end, "if err != nil")
map("n", "<leader>ge", "o<Plug>(go-iferr)", "if err != nil", { remap = true })
