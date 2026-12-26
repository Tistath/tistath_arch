-- 按语法折叠
vim.wo[0][0].foldmethod = "expr"
-- 根据语法树折叠
vim.wo[0][0].foldexpr   = "v:lua.vim.treesitter.foldexpr()"

-- 当前层级折叠阈值
vim.opt.foldlevel       = 99
-- 打开文件时折叠阈值
vim.opt.foldlevelstart  = 99
