-- 代码调试
return {
{
  "mfussenegger/nvim-dap",

  event = {
    "BufReadPost",
    "BufNewFile",
  },

  config = function()
    local dap = require("dap")

    -- GNU Debugger适配器
    dap.adapters.gdb = {
      -- 执行外部命令
      type = "executable",

      -- 使用gdb
      command = "gdb",

      args = {
        -- GDB的dap模式
        "--interpreter = dap",
        -- 执行命令：格式化结构体打印
        "--eval-command", "set print pretty on",
      },
    }
    -- C++适配器
    dap.configurations.cpp = {
      {
        -- 配置名称
        name = "Launch",

        -- 启用以上gdb适配器
        type = "gdb",

        -- 请求启动新程序
        request = "launch",

        -- 输入可执行文件
        program = function()
          return vim.fn.input("Path: ", vim.fn.getcwd() .. '/', "file")
        end,


        -- 运行目录为项目根目录
        cwd = "${workspaceFolder}",

        -- 不在main()开头停
        stopAtBeginningOfMainSubprogram = false,
      },
    }

    -- 定义高亮组
    vim.api.nvim_set_hl(0, "DapBreakpoint", { ctermbg = 0 })
    vim.api.nvim_set_hl(0, "DapLogPoint",   { ctermbg = 0 })
    vim.api.nvim_set_hl(0, "DapStopped",    { ctermbg = 0 })
    -- 定义图标
    local dap_breakpoint = {
      error = {
        text = '●',
        texthl = "DapBreakpoint",
        linehl = "DapBreakpoint",
        numhl = "DapBreakpoint",
      },
      condition = {
        text = '󰟃',
        texthl = "DapBreakpoint",
        linehl = "DapBreakpoint",
        numhl = "DapBreakpoint",
      },
      rejected = {
        text = '󰃤',
        texthl = "DapBreakpoint",
        linehl = "DapBreakpoint",
        numhl = "DapBreakpoint",
      },
      logpoint = {
        text = '',
        texthl = "DapLogPoint",
        linehl = "DapLogPoint",
        numhl = "DapLogPoint",
      },
      stopped = {
        text = '󰜴',
        texthl = "DapStopped",
        linehl = "DapStopped",
        numhl = "DapStopped",
      },
    }
    -- 注册图标
    vim.fn.sign_define("DapBreakpoint",          dap_breakpoint.error )
    vim.fn.sign_define("DapBreakpointCondition", dap_breakpoint.condition )
    vim.fn.sign_define("DapBreakpointRejected",  dap_breakpoint.rejected )
    vim.fn.sign_define("DapLogPoint",            dap_breakpoint.logpoint )
    vim.fn.sign_define("DapStopped",             dap_breakpoint.stopped )
  end,

  keys = {
    { "<Leader>dk", function() require("dap").continue()                             end, desc = "继续执行"     },
    { "<Leader>dl", function() require("dap").step_over()                            end, desc = "单步跳过"     },
    { "<Leader>di", function() require("dap").step_into()                            end, desc = "单步进入"     },
    { "<Leader>do", function() require("dap").step_out()                             end, desc = "单步跳出"     },
    { "<Leader>db", function() require("dap").toggle_breakpoint()                    end, desc = "开/关断点"    },
    { "<Leader>dB", function() require("dap").set_breakpoint(vim.fn.input("Cond: ")) end, desc = "条件断点"     },
    { "<Leader>dr", function() require("dap").repl.open()                            end, desc = "打开交互面板" },
    { "<Leader>dc", function() require("dap").run_to_cursor()                        end, desc = "运行到光标"   },
    { "<Leader>dq", function() require("dap").disconnect()                           end, desc = "停止调试"     },
    { "<Leader>dv", function() require("dap.ui.widgets").hover()                     end, desc = "查看变量"     },
  },
},
-- 调试时显示信息
{
  "theHamsta/nvim-dap-virtual-text",

  event = {
    "BufReadPost",
    "BufNewFile",
  },

  dependencies = {
    -- 调试本体
    "mfussenegger/nvim-dap",
  },

  opts = {
    -- 启用变量悬浮面板
    enabled = true,

    -- 高亮发生变化的变量
    highlight_changed_variables = true,
    -- 高亮新变量
    highlight_new_as_changed = true,

    -- 显示停止原因
    show_stop_reason = true,

    -- 显示在行尾
    virt_text_pos = "eol",
    virt_lines = false,
    -- 自动调整列位置
    virt_text_win_col = nil,
  },
},
-- 断点调试界面
{
  "rcarriga/nvim-dap-ui",

  event = {
    "BufReadPost",
    "BufNewFile",
  },

  dependencies = {
    -- 调试本体
    "mfussenegger/nvim-dap",
    -- 异步I/O库
    "nvim-neotest/nvim-nio",
  },

  opts = {
    -- 各面板键位
    element_mappings = {
      -- 变量
      scopes = {
        -- 编辑变量值
        edit = 'e',
        -- 送到交互面板
        repl = 'r',
      },
      -- 栈
      stacks = {
        -- 跳转到栈帧
        open = 'o',
      },
      -- 断点
      breakpoints = {
        -- 打开断点位置
        open = 'o',
        -- 开/关断点
        toggle = 't',
      },
      -- 监视
      watches = {
        -- 编辑监视表达式
        edit = 'e',
        -- 送到交互面板
        repl = 'r',
      },
    },
    -- 布局
    layouts = {
      {
        elements = {
          "scopes",
          "stacks",
          "breakpoints",
          "watches",
        },
        size = 0.2,
        position = "left",
      },
      {
        -- 交互面板
        elements = {
          "repl",
        },
        size = 0.25,
        position = "bottom",
      },
      {
        -- 控制台
        elements = {
          "console",
        },
        size = 0.2,
        position = "right",
      },
    },
    -- 浮动窗口
    floating = {
      -- 不限尺寸
      max_height = nil,
      max_width = nil,
      -- 圆角
      border = "rounded",
      mappings = {
        -- 关闭
        close = {
          'q',
          "<Esc>",
        },
      },
    },
  },

  config = function()
    local dapui = require("dapui")
    local dap = require("dap")

    -- 调试时打开
    dap.listeners.after.event_initialized["dapui_config"] = function()
      dapui.open()
    end
    -- 调试结束时关闭
    dap.listeners.before.event_terminated["dapui_config"] = function()
      dapui.close()
    end
    dap.listeners.before.event_exited["dapui_config"]     = function()
      dapui.close()
    end

    vim.keymap.set('n', "<Leader>du", dapui.toggle, { desc = "开/关DAP UI" })
  end,
},
}
