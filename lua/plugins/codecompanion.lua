return {
    {
        "olimorris/codecompanion.nvim",
        lazy = false,
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-treesitter/nvim-treesitter",
        },
        keys = {
            { "<leader>aa", "<cmd>CodeCompanionChat Toggle<cr>", mode = { "n", "v" }, desc = "CodeCompanion Chat" },
            { "ga", "<cmd>CodeCompanionChat Add<cr>", mode = "v", desc = "CodeCompanion Add selection" },
        },
        opts = {
            interactions = {
                chat = { adapter = "deepseek" },
                inline = { adapter = "deepseek" },
                cmd = { adapter = "deepseek" },
            },
        },
    },
}
