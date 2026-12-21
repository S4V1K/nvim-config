return {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = {
        "mason-org/mason.nvim",
        "mason-org/mason-lspconfig.nvim",
    },
    opts = {
        ensure_installed = {
            -- LSP-серверы (имена из nvim-lspconfig)
            "bashls",
            "clangd",
            "pylsp", -- python-lsp-server; pyright сознательно не ставим, чтобы не было двух LSP на .py
            "lua_ls",
            "rust_analyzer",
            "intelephense", -- или "phpactor"
            "html",
            "cssls",
            "ts_ls",
            "dockerls",
            "docker_compose_language_service",
            "yamlls",
            "lemminx",

            -- Форматтеры и линтеры
            "prettier",
            "ruff",
            "shfmt",
            "stylua",
            "blade-formatter",
            "pint",
            -- DAP-адаптеры (codelldb, js-debug-adapter, php-debug-adapter, netcoredbg)
            -- ставит mason-nvim-dap — см. lua/plugins/dap.lua
        },
        auto_update = false, -- можно включить, если хотите автообновление
        run_on_start = true, -- устанавливать/проверять при старте Neovim
        start_delay = 3000, -- задержка перед стартом (мс)
        integrations = {
            ["mason-lspconfig"] = true, -- позволяет использовать имена LSP-серверов
            ["mason-nvim-dap"] = true, -- для DAP-адаптеров (опционально)
        },
    },
}
