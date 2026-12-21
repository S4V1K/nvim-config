return {
    "mason-org/mason-lspconfig.nvim",
    opts = {
        -- pyright уже лежит в mason/packages — исключаем, чтобы на .py
        -- работало только pylsp
        automatic_enable = {
            exclude = { "pyright" },
        },
    },
    dependencies = {
        "mason-org/mason.nvim",
        "neovim/nvim-lspconfig",
    },
}
