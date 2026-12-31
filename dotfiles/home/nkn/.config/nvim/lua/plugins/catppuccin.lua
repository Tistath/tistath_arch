-- Catppuccin颜色主题
return {
  "catppuccin/nvim",

  priority = 99,

  opts = {
    -- 口味
    flavour = "mocha",
    background = {
      light = "mocha",
      dark = "mocha",
    },

    -- 全局透明背景
    transparent_background = true,
    float = {
      transparent = true,
    },
    -- 集成
    integrations = {
      blink_cmp = {
        -- 补全菜单圆角
        style = 'bordered',
      },
      noice = true,
      notify = true,
      dap = true,
      dap_ui = true,
      treesitter_context = true,
      rainbow_delimiters = true,
      render_markdown = true,
      lsp_trouble = true,
      which_key = true,
    },
  },

  config = function()
    -- 设置主题
    vim.cmd.colorscheme("catppuccin-nvim")
  end,
}
