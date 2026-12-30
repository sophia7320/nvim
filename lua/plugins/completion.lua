return {
    {
        "saghen/blink.cmp",
        version = "1.*",

        opts = {
            keymap = {
                preset = "super-tab",
                ["<CR>"] = { "select_and_accept", "fallback" },
                ["<Tab>"] = { "select_and_accept", "fallback" },
            },

            completion = {
                documentation = { window = { border = "rounded" } },
            },

            fuzzy = {
                implementation = "prefer_rust",
            },
        },
    },
}
