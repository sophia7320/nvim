return {
    "linux-cultist/venv-selector.nvim",
    event = "VeryLazy",
    -- branch = "regexp", -- 使用最新分支
    dependencies = { "neovim/nvim-lspconfig", "nvim-telescope/telescope.nvim" },
    config = function()
        require("venv-selector").setup()
    end,
}
