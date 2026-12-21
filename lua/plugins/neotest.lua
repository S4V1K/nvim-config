-- lua/plugins/neotest.lua
return {
    "nvim-neotest/neotest",
    dependencies = {
        "nvim-neotest/nvim-nio",
        "antoinemadec/FixCursorHold.nvim", -- рекомендуется для корректной работы neotest
        "nvim-lua/plenary.nvim",
        -- Адаптеры для тест-раннеров
        "olimorris/neotest-phpunit", -- для PHPUnit (Yii2)
        "rouge8/neotest-rust", -- для Rust (cargo-nextest)
        "marilari88/neotest-vitest",
        -- Для C# специализированного адаптера нет; можно использовать vim-test как fallback
        -- "nvim-neotest/neotest-vim-test",
    },
    config = function()
        require("neotest").setup({
            adapters = {
                -- PHP / Yii2 (PHPUnit или Pest)
                require("neotest-phpunit")({
                    phpunit_cmd = function()
                        return "vendor/bin/phpunit"
                    end,
                    root_files = { "composer.json", "phpunit.xml", "phpunit.xml.dist" },
                }),

                -- Rust (cargo-nextest)
                require("neotest-rust")({
                    args = { "--no-capture" },
                }),

                -- JavaScript / TypeScript
                require("neotest-vitest"),
            },
        })

        -- Клавиши для управления тестами
        local neotest = require("neotest")
        vim.keymap.set("n", "<leader>tt", function()
            neotest.run.run()
        end, { desc = "Neotest: Run nearest test" })
        vim.keymap.set("n", "<leader>tf", function()
            neotest.run.run(vim.fn.expand("%"))
        end, { desc = "Neotest: Run file" })
        vim.keymap.set("n", "<leader>to", function()
            neotest.output.open()
        end, { desc = "Neotest: Show output" })
        vim.keymap.set("n", "<leader>ts", function()
            neotest.summary.toggle()
        end, { desc = "Neotest: Toggle summary" })
    end,
}
