-- 缩进、作用域线
return{
  "shellRaining/hlchunk.nvim",

  event = {
    "BufReadPost",
    "BufNewFile",
  },

  opts = {
    -- 代码块标注
    chunk = {
      enable = true,
      -- 禁用动画
      delay = 0,
      style = {
        -- 正常色
        "#cba6f7", -- (catppuccin-mocha-Mauve)
        -- 错误提示色
        "#f38ba8", -- (catppuccin-mocha-Red)
      },
    },
    -- 缩进线
    indent = {
      enable = true,
      chars = {
        '>',
      },
      -- 空行不显示
      filter_list = {
        function(v)
          local line = vim.fn.getline(v.lnum + 1)
          return not line:match("^%s*$")
        end,
      },
    },
  },
}
