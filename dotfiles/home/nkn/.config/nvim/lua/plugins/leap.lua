-- 跳转
return {
  "folke/flash.nvim",

  event = {
    "VeryLazy"
  },

  opts = {
    -- 标签字符集
    labels = "abcdefghijklmnopqrstuvwxyz1234567890",
  },

  keys = {
    { 's',     mode = { 'n', 'x', 'o' }, function() require("flash").jump()              end, desc = "跳转"           },
    { 'S',     mode = { 'n', 'x', 'o' }, function() require("flash").treesitter()        end, desc = "选择语法节点"   },
    { 'r',     mode = { 'o',          }, function() require("flash").remote()            end, desc = "待决远程操作"   },
    { 'R',     mode = { 'o', 'x',     }, function() require("flash").treesitter_search() end, desc = "待决语法点操作" },
  },
}
