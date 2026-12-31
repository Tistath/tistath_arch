-- 快捷键提示
return {
  "folke/which-key.nvim",

  event = {
    "VeryLazy",
  },

  dependencies = {
    -- 图标
    "nvim-mini/mini.icons",
  },

  opts = {
    -- 禁用图标
    icons = {
      mappings = false,
      rules = false
    },
    -- 窗口
    win = {
      -- 右侧 
      col = -1,
      -- 宽度
      width = 0.5,
      -- 圆角
      border = "rounded",
      -- 无标题
      title = false,
    },
  },
  config = function()
    -- 框线无背景
    vim.api.nvim_set_hl(0, "WhichKeyBorder", { bg = "NONE" })
  end,
}
