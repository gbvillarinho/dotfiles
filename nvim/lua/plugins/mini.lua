local modules = { "icons", "statusline", "pairs", "surround", "diff", "pick", "extra" }

local function pick(name, opts)
  return function() MiniPick.builtin[name](opts) end
end

return {
  "nvim-mini/mini.nvim",
  version = false,
  lazy = false,
  keys = {
    { "<leader>ff", pick("files"), desc = "Arquivos" },
    { "<leader>fg", pick("grep_live"), desc = "Buscar texto" },
    { "<leader>fb", pick("buffers"), desc = "Buffers" },
    { "<leader>fh", pick("help"), desc = "Ajuda" },
    { "<leader>fd", function() MiniExtra.pickers.diagnostic() end, desc = "Erros do projeto" },
  },
  config = function()
    for _, name in ipairs(modules) do
      require("mini." .. name).setup()
    end

    -- Seletor numa janela centralizada, estilo dialog.
    MiniPick.config.window.config = function()
      local height = math.floor(0.6 * vim.o.lines)
      local width = math.floor(0.6 * vim.o.columns)
      return {
        anchor = "NW",
        height = height,
        width = width,
        row = math.floor((vim.o.lines - height) / 2),
        col = math.floor((vim.o.columns - width) / 2),
      }
    end
  end,
}
