return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-mini/mini.icons" },
    event = "VeryLazy",
    opts = {
        options = {
            theme = "rose-pine",
            globalstatus = true,
        },
        sections = {
            lualine_x = { "diagnostics" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
    },
}
