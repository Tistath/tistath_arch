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

    -- 集成
    integrations = {
      blink_cmp = {
        -- 补全菜单圆角
        style = "bordered",
      },
      blink_pairs = true,
      flash = true,
      lualine = {
        all = function(colors)
          return {
            normal = {
              a = { bg = colors.blue,     fg = colors.base, gui = "bold", },
              b = { bg = "NONE",          fg = colors.text, },
              c = { bg = "NONE",          fg = colors.text, },
              y = { bg = "NONE",          fg = colors.text, },
              z = { bg = "NONE",          fg = colors.text, },
            },
            insert = {
              a = { bg = colors.green,    fg = colors.base, gui = "bold", },
            },
            terminal = {
              a = { bg = colors.sapphire, fg = colors.base, gui = "bold", },
            },
            command = {
              a = { bg = colors.peach,    fg = colors.base, gui = "bold", },
            },
            visual = {
              a = { bg = colors.lavender, fg = colors.base, gui = "bold", },
            },
            replace = {
              a = { bg = colors.maroon,   fg = colors.base, gui = "bold", },
            },
          }
        end,
      },
      mason = true,
      noice = true,
      dap = true,
      dap_ui = true,
      notify = true,
      nvim_surround = true,
      treesitter_context = true,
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
