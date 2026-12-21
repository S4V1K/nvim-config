return {
    "stevearc/conform.nvim",
    lazy = true,
    event = { "BufWritePre" },
    keys = {
        {
            "<leader>cf",
            function()
                require("conform").format()
            end,
            desc = "Format buffer",
        },
    },
    opts = {
        format_on_save = {
            timeout_ms = 500,
            lsp_format = "fallback",
        },
        formatters_by_ft = {
            php = { "pint" },
            blade = { "blade-formatter" }, -- вместо prettier
            python = { "ruff_format" },
            lua = { "stylua" },
            c = { "clang-format" },
            cpp = { "clang-format" },
            bash = { "shfmt" },
            sh = { "shfmt" },
            json = { "prettier" },
            javascript = { "prettier" },
            typescript = { "prettier" },
            typescriptreact = { "prettier" },
            javascriptreact = { "prettier" },
            html = { "prettier" },
            css = { "prettier" },
            scss = { "prettier" },
            less = { "prettier" },
            markdown = { "prettier" },
            yaml = { "prettier" },
            rust = { "rustfmt" },
        },
        formatters = {
            stylua = {
                prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
            },
        },
    },
}
