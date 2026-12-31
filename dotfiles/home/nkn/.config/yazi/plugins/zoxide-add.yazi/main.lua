-- 切换目录时添加进zoxide
local M = {}

function M:setup()
    ps.sub("cd", function()
        local cwd = cx.active.current.cwd
        if not cwd then
            return
        end
        Command("zoxide")
            :arg("add")
            :arg(tostring(cwd))
            :output()
    end)
end

return M
