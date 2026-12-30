return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",

        keys = {
            { "<leader>e", "<cmd>Neotree toggle<CR>", desc = "file explorer" },
            { "<leader>E", "<cmd>Neotree reveal<CR>", desc = "pick current file" },
        },
    },
    {
        "folke/which-key.nvim",

        opts = {
            preset = "modern",
            delay = 300,
        },

        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer Local Keymaps {which-key}",
            },
        },
    },
    {
        "nvim-mini/mini.nvim",
        event = "VeryLazy",

        config = function()
            require("mini.pairs").setup({
                modes = { command = true, terminal = true },
            })

            require("mini.ai").setup()
        end,
    },
    {
        "nvim-mini/mini.surround",
        event = "VeryLazy",
        opts = {},
    },
    {
        "nvim-mini/mini.comment",
        event = "VeryLazy",
        opts = {},
    },
    {
        "zhimsel/vim-stay",
        lazy = false,
    },
}
