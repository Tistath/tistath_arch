-- 用系统剪贴板
vim.opt.clipboard   = "unnamedplus"

-- 所有模式启用鼠标
vim.opt.mouse       = 'a'

-- 退格可删除缩进、行首尾
vim.opt.backspace   = "indent,eol,start"

-- 把-当作词的一部分
vim.opt.iskeyword:append('-')

-- 块选择可超出行尾
vim.opt.virtualedit = "block"
-- 块选择包含末字符
vim.opt.selection   = "inclusive"

-- 读取语法规范文件自动设置
vim.g.editorconfig  = true

-- 取消连行注释
vim.api.nvim_create_autocmd("FileType", {
    callback = function()
        vim.opt_local.formatoptions:remove({'r', 'o',})
    end,
})
