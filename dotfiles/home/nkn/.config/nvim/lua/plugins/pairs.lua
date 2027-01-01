-- 括号补全及高亮
return {
  "saghen/blink.pairs",

  event = {
    "BufReadPost",
    "BufNewFile",
  },

  build = function()
    local blink = require("blink.pairs")
    -- 构建组件
    blink.build():pwait(60000)
  end,

  dependencies = {
    "saghen/blink.lib",
  },

  opts = {
  },
}
