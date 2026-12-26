-- 通知系统
return {
    "rcarriga/nvim-notify",

    event  = {
        "VeryLazy",
    },

    config = function()
        local notify = require("notify")

        notify.setup({
            -- 动画帧率
            fps           = 60,

            -- 消息图标
            icons         = {
                DEBUG = '',
                ERROR = '',
                INFO  = '',
                TRACE = '✎',
                WARN  = '',
            },

            -- 消息等级：警告
            level         = 3,

            -- 最小宽度
            minimum_width = 50,

            -- 淡入滑出
            stages        = "fade_in_slide_out",

            -- 消失ms
            timeout       = 3000,

            -- 新消息在底部
            top_down      = false,

            -- 样式
            render        = "wrapped-compact",
        })
    end,
}
