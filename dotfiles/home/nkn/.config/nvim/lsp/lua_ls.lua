-- Lua
return {
    cmd = {
        "lua-language-server",
    },
    filetypes = {
        "lua",
    },
    settings = {
        Lua = {
            hint = {
                enable = true,
                semicolon = "Disable",
            },

            diagnostics = {
                globals = {
                    "vim",
                },
            },
        },
    },
}
