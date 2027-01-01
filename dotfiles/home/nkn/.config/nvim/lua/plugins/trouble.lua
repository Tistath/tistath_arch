-- 错误信息
return {
  "folke/trouble.nvim",

  event = {
    "BufReadPost",
    "BufNewFile",
  },

  dependencies = {
    -- 图标
    "nvim-mini/mini.icons",
  },

  keys = {
    { "<leader>td", function() require("trouble").toggle({ mode = "diagnostics", filter = { buf = 0 }, }) end, desc = "当前文件诊断", silent = true, },
    { "<leader>tl", function() require("trouble").toggle("qflist")                                        end, desc = "快速修复列表", silent = true, },
  },
}
