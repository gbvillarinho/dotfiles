local opt = vim.opt

-- Interface
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.termguicolors = true
opt.laststatus = 3
opt.showmode = false
opt.winborder = "rounded"
opt.scrolloff = 8
opt.wrap = false
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Edição
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true
opt.undofile = true
opt.swapfile = false
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.completeopt = { "menuone", "noselect", "popup", "fuzzy" }

-- Busca
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = "split"

-- Janelas e tempo de resposta
opt.splitright = true
opt.splitbelow = true
opt.updatetime = 250
opt.timeoutlen = 400
