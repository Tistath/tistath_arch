-- 自动补全括号
return {
  "windwp/nvim-autopairs",

  event = {
    "BufReadPost",
    "BufNewFile",
  },

  opts = {
  },
}
