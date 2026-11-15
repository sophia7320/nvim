return {
    {
        "mason-org/mason.nvim",
        lazy = false,
        opts = {
            ui = {
                border = "rounded",
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗",
                },
            },
        },
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = { "mason-org/mason.nvim" },
        opts = {
            servers = {
                -- 上游 clangd 配置声明了 c.doxygen/cpp.doxygen 这两个未注册的 filetype，
                -- nvim 0.12 会因此报 Unknown filetype；这里只保留真实文件类型。
                clangd = { filetypes = { "c", "cpp", "objc", "objcpp", "cuda" } },
            },
        },
    },
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        opts = {
            ensure_installed = {
                "stylua",
                "ruff",
                "prettierd",
                "eslint_d",
                "selene",
                "clang-format",
                "codelldb",
            },
        },
    },
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            "mason-org/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        opts = {
            ensure_installed = {
                "lua_ls",
                "ts_ls",
                "pyright",
                "clangd",
            },
            automatic_enable = true,
        },
    },
    {
        "mfussenegger/nvim-lint",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            linters_by_ft = {
                python = { "ruff" },
                javascript = { "eslint_d" },
                typescript = { "eslint_d" },
                lua = { "selene" },
            },
            linters = {
                selene = {
                    -- selene 的配置按 cwd 查找，而 nvim 的 cwd 不一定是项目根：
                    -- 显式把「就近的 selene.toml」或本配置仓库的那份传给 --config。
                    args = {
                        "--display-style",
                        "json",
                        function()
                            local cfg = vim.fs.find("selene.toml", {
                                path = vim.fs.dirname(vim.api.nvim_buf_get_name(0)),
                                upward = true,
                            })[1]
                            return "--config=" .. (cfg or (vim.fn.stdpath("config") .. "/selene.toml"))
                        end,
                        "-",
                    },
                },
            },
        },
    },
}
