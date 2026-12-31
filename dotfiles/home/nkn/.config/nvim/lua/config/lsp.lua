-- 狭义编程语言
vim.lsp.enable("lua_ls")       -- Lua
vim.lsp.enable("basedpyright") -- Python
vim.lsp.enable("clangd")       -- C/C++

-- 配置语言
vim.lsp.enable("jsonls")       -- JSON
vim.lsp.enable("yamlls")       -- YAML
vim.lsp.enable("tombi")        -- TOML
vim.lsp.enable("marksman")     -- Markdown

-- Shell语言
vim.lsp.enable("bashls")       -- Shell

-- 标记语言
vim.lsp.enable("html")         -- HTML
vim.lsp.enable("cssls")        -- CSS
vim.lsp.enable("lemminx")      -- XML
vim.lsp.enable("texlab")       -- LaTeX

-- 提示
vim.diagnostic.config({
    virtual_text = {
        prefix = '!',
        spacing = 4,
    },
    signs = true,
    underline = false,
    update_in_insert = false,
})

-- 快捷键
vim.keymap.set('n', "gd",  vim.lsp.buf.definition,      { desc = "跳转到定义"     })
vim.keymap.set('n', "gD",  vim.lsp.buf.declaration,     { desc = "跳转到声明"     })
vim.keymap.set('n', "grr", vim.lsp.buf.references,      { desc = "查找引用"       })
vim.keymap.set('n', "gri", vim.lsp.buf.implementation,  { desc = "跳转到实现"     })
vim.keymap.set('n', "grt", vim.lsp.buf.type_definition, { desc = "跳转到类型定义" })
vim.keymap.set('n', "K",   vim.lsp.buf.hover,           { desc = "显示悬浮文档"   })
vim.keymap.set('n', "gs",  vim.lsp.buf.signature_help,  { desc = "显示函数签名"   })
vim.keymap.set('n', "grn", vim.lsp.buf.rename,          { desc = "重命名符号"     })
vim.keymap.set('n', "gra", vim.lsp.buf.code_action,     { desc = "代码操作"       })
vim.keymap.set('n', "gl",  vim.diagnostic.open_float,   { desc = "查看当前行诊断" })
vim.keymap.set('n', "[d",  vim.diagnostic.goto_prev,    { desc = "上一个诊断"     })
vim.keymap.set('n', "]d",  vim.diagnostic.goto_next,    { desc = "下一个诊断"     })
