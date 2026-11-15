return {
    -- 1. nvim-dap 核心调试引擎 + 各语言 launch 配置
    {
        "mfussenegger/nvim-dap",
        config = function()
            local dap = require("dap")

            -- mason-nvim-dap 在注册顺序早于 debugpy 安装完成时不会挂上 python 适配器，这里补一次
            if not dap.adapters.python then
                dap.adapters.python = {
                    type = "executable",
                    command = vim.fn.exepath("debugpy-adapter"),
                }
            end

            -- Python：适配器由 mason-nvim-dap 的 debugpy 处理器注册
            dap.configurations.python = {
                {
                    type = "python",
                    request = "launch",
                    name = "Launch file",
                    program = "${file}",
                    console = "integratedTerminal",
                    justMyCode = false,
                    pythonPath = function()
                        local cwd = vim.fn.getcwd()
                        for _, dir in ipairs({ ".venv", "venv" }) do
                            local python = cwd .. "/" .. dir .. "/bin/python"
                            if vim.fn.executable(python) == 1 then
                                return python
                            end
                        end
                        return "python3"
                    end,
                },
            }

            -- C / C++：适配器由 mason-nvim-dap 的 codelldb 处理器注册
            dap.configurations.c = {
                {
                    type = "codelldb",
                    request = "launch",
                    name = "Launch file",
                    program = function()
                        return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                    end,
                    cwd = "${workspaceFolder}",
                },
                {
                    type = "codelldb",
                    request = "attach",
                    name = "Attach to process",
                    pid = require("dap.utils").pick_process,
                    cwd = "${workspaceFolder}",
                },
            }
            dap.configurations.cpp = dap.configurations.c
        end,
        keys = {
            {
                "<leader>dB",
                function()
                    require("dap").toggle_breakpoint()
                end,
                desc = "Debug: Toggle breakpoint",
            },
            {
                "<leader>dc",
                function()
                    require("dap").continue()
                end,
                desc = "Debug: Continue",
            },
            {
                "<leader>di",
                function()
                    require("dap").step_into()
                end,
                desc = "Debug: Step Into",
            },
            {
                "<leader>do",
                function()
                    require("dap").step_over()
                end,
                desc = "Debug: Step Over",
            },
            {
                "<leader>dO",
                function()
                    require("dap").step_out()
                end,
                desc = "Debug: Step Out",
            },
            {
                "<leader>dt",
                function()
                    require("dap").terminate()
                end,
                desc = "Debug: Terminate",
            },
            {
                "<leader>dr",
                function()
                    require("dap").repl.open()
                end,
                desc = "Debug: Open REPL",
            },
        },
    },

    -- 2. Mason 调试适配器管理
    {
        "jay-babu/mason-nvim-dap.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "mfussenegger/nvim-dap",
        },
        opts = {
            ensure_installed = { "debugpy", "codelldb" },
            automatic_installation = true,
        },
    },

    -- 3. nvim-dap-ui 图形界面
    {
        "rcarriga/nvim-dap-ui",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio",
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")
            dapui.setup()
            dap.listeners.after.event_initialized["dapui_config"] = function()
                dapui.open()
            end
            dap.listeners.before.event_terminated["dapui_config"] = function()
                dapui.close()
            end
            dap.listeners.before.event_exited["dapui_config"] = function()
                dapui.close()
            end
            vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "Debug: Toggle UI" })
        end,
    },

    -- 4. 变量代码行内显示
    {
        "theHamsta/nvim-dap-virtual-text",
        dependencies = { "mfussenegger/nvim-dap" },
        config = true,
    },
}
