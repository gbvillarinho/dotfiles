local parsers = { "go", "gomod", "gosum", "gowork", "lua", "markdown", "markdown_inline", "json", "yaml", "sql" }

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install(parsers)
  end,
}
