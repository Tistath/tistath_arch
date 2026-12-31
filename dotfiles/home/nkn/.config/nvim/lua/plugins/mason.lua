return {
  {
    "mason-org/mason.nvim",

    event = {
      "BufReadPost",
      "BufNewFile",
    },

    opts = {
    },
  },
  {
    "mason-org/mason-lspconfig.nvim",

    event = {
      "BufReadPost",
      "BufNewFile",
    },

    dependencies = {
      "mason-org/mason.nvim",
    },

    opts = {
      -- 安装列表
      ensure_installed = {
        -- 狭义编程语言
        "lua_ls",       -- Lua
        "basedpyright", -- Python
        "clangd",       -- C/C++

        -- 配置语言
        "jsonls",       -- JSON
        "yamlls",       -- YAML
        "tombi",        -- TOML
        "marksman",     -- Markdown

        -- Shell语言
        "bashls",       -- Shell

        -- 标记语言
        "html",         -- HTML
        "cssls",        -- CSS
        "lemminx",      -- XML
        "texlab",       -- LaTeX      
      },
    },
  },
}
