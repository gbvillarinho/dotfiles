return {
  "nvim-tree/nvim-tree.lua",
  lazy = false,
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Árvore de arquivos" },
  },
  opts = {
    view = { width = 32 },
    update_focused_file = { enable = true },
    filters = { git_ignored = false },
    renderer = {
      indent_markers = { enable = true },
      icons = {
        show = { file = false, folder = false, folder_arrow = true, git = false },
        glyphs = { folder = { arrow_closed = "›", arrow_open = "⌄" } },
      },
    },
  },
}
