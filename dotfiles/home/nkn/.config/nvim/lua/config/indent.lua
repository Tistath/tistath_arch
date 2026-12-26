-- Tab显示宽度
vim.opt.tabstop     = 4
-- 自动缩进宽度
vim.opt.shiftwidth  = 4
-- 插入模式Tab宽度
vim.opt.softtabstop = 4

-- Tab转空格
vim.opt.expandtab   = true

-- 继承上一行缩进
vim.opt.autoindent  = true
-- 根据语法缩进
vim.opt.smartindent = true
-- 缩进对齐到shiftwidth的倍数
vim.opt.shiftround  = true
-- 行首shiftwidth，其他tabstop
vim.opt.smarttab    = true
-- 根据语法树缩进
vim.bo.indentexpr  = "v:lua.vim.treesitter.indentexpr()"
