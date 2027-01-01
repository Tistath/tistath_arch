-- 信息栏
return {
  "nvim-lualine/lualine.nvim",

  lazy = false,

  dependencies = {
    -- 图标
    "nvim-mini/mini.icons",
  },

  opts = {
    options = {
      -- 分隔符
      component_separators = {
        left = '',
        right = '',
      },
      section_separators = {
        left = '',
        right = '',
      },
      -- 主题
      theme = "catppuccin-nvim",
    },
    -- 显示项
    sections = {
      lualine_a = {"mode"},
      lualine_b = {"branch", "diff", "diagnostics", },
      lualine_c = {"filename"},
      lualine_x = {},
      lualine_y = {"progress"},
      lualine_z = {"location"},
    },
  },
}
