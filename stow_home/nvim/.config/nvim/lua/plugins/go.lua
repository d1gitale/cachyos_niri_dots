return {
  "ray-x/go.nvim",
  dependencies = {
    "ray-x/guihua.lua",
    "neovim/nvim-lspconfig",
  },
  opts = {
    -- Turn off go.nvim's built-in format/import hooks to prevent conflicts with LazyVim
    lsp_fmt = false,
    lsp_gofmt = false,
  },
  config = function(_, opts)
    require("go").setup(opts)
  end,
  event = { "CmdlineEnter" },
  ft = { "go", "gomod" },
  build = ':lua require("go.install").update_all_sync()',
}
