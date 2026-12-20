---@type LazySpec
return {
  {
    "mrjones2014/smart-splits.nvim",
    opts = function(_, opts)
      if vim.env.HC_TERMINAL_ID and vim.fn.executable("herdr-app") == 1 then
        opts.at_edge = function(ctx)
          vim.system({ "herdr-app", "do", "pane.go", "--direction", ctx.direction })
        end
      end
    end,
  },
  {
    name = "vim-herdr-navigation",
    dir = vim.fn.expand("~/.config/herdr/plugins/github/vim-herdr-navigation-a8bf42123d81"),
    lazy = false,
    enabled = vim.env.HERDR_PANE_ID ~= nil and vim.env.HERDR_PANE_ID ~= "",
    config = function()
      dofile(vim.fn.expand("~/.config/herdr/plugins/github/vim-herdr-navigation-a8bf42123d81/editor/nvim.lua"))
    end,
  },
}
