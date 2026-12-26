-- 真彩色
vim.opt.termguicolors = true

-- 背景
vim.opt.background    = "dark"

-- 启用Nerd Font
vim.g.have_nerd_font  = true

-- 光标样式
vim.opt.guicursor     = "n-v-c-ve-i-ci:block,"
                      .. "r-cr-o:hor1"

-- 关闭浮窗背景
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
