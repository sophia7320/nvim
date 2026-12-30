-- rust-analyzer 里的 linkedProjects 是相对 rust-analyzer 的 workspace root 解析的，
-- 而 .vscode/settings.json 里的相对路径是按编辑器工作区（通常是仓库根）写的。
-- 这里只把解析不出来的相对路径按「RA 根 -> 配置文件所在的根」的顺序重写成绝对路径。
local function rebase_linked_projects(list, roots)
    for i, entry in ipairs(list or {}) do
        if type(entry) == "string" and not entry:match("^/") then
            for _, base in ipairs(roots) do
                if base then
                    local candidate = vim.fs.normalize(base .. "/" .. entry)
                    if vim.uv.fs_stat(candidate) then
                        list[i] = candidate
                        break
                    end
                end
            end
        end
    end
end

return {
    "mrcjkb/rustaceanvim",
    version = "^9",
    lazy = false,
    init = function()
        -- 把项目本地的 .vscode/settings.json / codesettings.json 合并进 rust-analyzer 的配置。
        -- 只能放在 before_init 里：rustaceanvim 的 server.settings 会被 init 参数覆盖。
        vim.lsp.config("rust-analyzer", {
            before_init = function(params, config)
                local merged = require("codesettings").with_local_settings("rust-analyzer", {
                    settings = config.settings or {},
                })
                config.settings = merged.settings

                local ra = merged.settings["rust-analyzer"] or merged.settings
                local cs_root = require("codesettings.util").get_root()
                rebase_linked_projects(ra.linkedProjects, { config.root_dir, cs_root })

                params.initializationOptions = ra
            end,
        })

        vim.g.rustaceanvim = {
            server = {
                -- Keep rust-analyzer independent of the project-pinned rust toolchain.
                cmd = {
                    vim.fn.expand("~/.rustup/toolchains/stable-x86_64-unknown-linux-gnu/bin/rust-analyzer"),
                },
                on_attach = function(_, bufnr)
                    local map_opts = { buffer = bufnr, silent = true }
                    vim.keymap.set("n", "K", function()
                        vim.cmd.RustLsp({ "hover", "actions" })
                    end, map_opts)
                    vim.keymap.set("n", "gd", function()
                        vim.lsp.buf.definition()
                    end, map_opts)
                    vim.keymap.set("n", "<leader>ca", function()
                        vim.cmd.RustLsp("codeAction")
                    end, map_opts)
                    vim.keymap.set("n", "<leader>rr", "<cmd>RustLsp runnables<CR>", map_opts)
                end,
                default_settings = {
                    ["rust-analyzer"] = {
                        cargo = { buildScripts = { enable = true } },
                        procMacro = { enable = true },
                    },
                },
            },
            dap = {},
        }
    end,
}
