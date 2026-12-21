return {
    "prichrd/netrw.nvim",
    dependencies = {
        "nvim-mini/mini.icons",
    },
    keys = {
        -- открытая папка в netrw, переехала из savik/set.lua
        { "<leader>pv", vim.cmd.Ex, desc = "Netrw (Ex)" },
    },
    opts = {
        use_devicons = true,
        -- Можно добавить свои маппинги (см. ниже)
        mappings = {},
    },
    config = function(_, opts)
        -- Важно: инициализируем mini.icons
        require("mini.icons").setup()
        -- Настраиваем netrw.nvim с переданными опциями
        require("netrw").setup(opts)
    end,
}
