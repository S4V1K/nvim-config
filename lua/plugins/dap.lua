-- lua/plugins/dap.lua
return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "rcarriga/nvim-dap-ui",
        "nvim-neotest/nvim-nio", -- зависимость для dap-ui и neotest
        "theHamsta/nvim-dap-virtual-text", -- показывает значения переменных в коде
        "jay-babu/mason-nvim-dap.nvim", -- автоматическая установка адаптеров через Mason
    },
    config = function()
        local dap = require("dap")
        local dapui = require("dapui")

        -- 1. Настройка mason-nvim-dap (установка и регистрация адаптеров)
        -- mason-nvim-dap сам создаёт dap.adapters.* для этих пакетов,
        -- поэтому вручную адаптеры объявлять не нужно.
        -- ВАЖНО: ensure_installed принимает ИМЕНА АДАПТЕРОВ nvim-dap
        -- (ключи внутренней таблицы cppdbg/php/coreclr/js/codelldb...), а не
        -- mason-пакеты: с "php-debug-adapter"/"netcoredbg"/"js-debug-adapter"
        -- маппинг не находился и установка молча не происходила (проверено
        -- fresh-boot: доезжал только codelldb).
        require("mason-nvim-dap").setup({
            -- КРИТИЧНО: без ключа handlers плагин вообще не вызывает
            -- setup_handlers(), т.е. НЕ регистрирует dap.adapters.* для уже
            -- установленных пакетов (пустой таблицы достаточно).
            handlers = {},
            ensure_installed = {
                "php", -- -> php-debug-adapter (Xdebug)
                "coreclr", -- -> netcoredbg (C#)
                "codelldb", -- -> codelldb (Rust/C/C++)
                "js", -- -> js-debug-adapter (JS/TS)
            },
            automatic_installation = true,
        })

        -- 2. Настройка интерфейса dap-ui
        dapui.setup()

        -- 2b. Значения переменных inline (без setup плагин не активируется)
        require("nvim-dap-virtual-text").setup()

        -- 3. Автоматическое открытие/закрытие dap-ui при старте/завершении сессии
        dap.listeners.after.event_initialized["dapui_config"] = function()
            dapui.open()
        end
        dap.listeners.before.event_terminated["dapui_config"] = function()
            dapui.close()
        end
        dap.listeners.before.event_exited["dapui_config"] = function()
            dapui.close()
        end

        -- 3b. JS/TS: mason-nvim-dap v1 умеет СТАВИТЬ js-debug-adapter (ключ 'js'),
        -- но не регистрировать его: в его mappings/adapters/ нет файла js.lua.
        -- Поэтому адаптер объявлен вручную (пакет всё равно ставит mason).
        dap.adapters["pwa-node"] = {
            type = "server",
            host = "localhost",
            port = "${port}",
            executable = {
                -- mason кладёт bash-шим с именем пакета (он запускает
                -- node .../js-debug/src/dapDebugServer.js); каталог js-debug —
                -- это npm-модуль, на него указывать нельзя (так было в старых
                -- ручных адаптерах, которые, выходит, не работали)
                command = vim.fn.stdpath("data") .. "/mason/packages/js-debug-adapter/js-debug-adapter",
                args = { "${port}" },
            },
        }
        local js_launch = {
            name = "Launch file (pwa-node)",
            type = "pwa-node",
            request = "launch",
            program = "${file}",
            cwd = "${workspaceFolder}",
            sourceMaps = true,
            runtimeExecutable = "node",
        }
        for _, ft in ipairs({ "javascript", "javascriptreact", "typescript", "typescriptreact" }) do
            dap.configurations[ft] = { js_launch }
        end

        -- 4. Конфигурации для PHP (Yii2 / Xdebug)
        -- Адаптер dap.adapters.php регистрирует mason-nvim-dap (php-debug-adapter)
        dap.configurations.php = {
            {
                type = "php",
                request = "launch",
                name = "Listen for Xdebug",
                port = 9003,
                pathMappings = {
                    -- При необходимости настройте под Docker/удалённый сервер
                    -- ["/var/www/html"] = "${workspaceFolder}",
                },
            },
        }

        -- 5. Конфигурации для C# (.NET / netcoredbg)
        -- Адаптер dap.adapters.coreclr регистрирует mason-nvim-dap (netcoredbg)
        dap.configurations.cs = {
            {
                type = "coreclr",
                name = "launch - netcoredbg",
                request = "launch",
                program = function()
                    return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
                end,
                env = {
                    ASPNETCORE_ENVIRONMENT = "Development",
                },
                cwd = "${workspaceFolder}",
            },
        }

        -- 6. Конфигурации для Rust (codelldb)
        -- Адаптер dap.adapters.codelldb регистрирует mason-nvim-dap (codelldb)
        dap.configurations.rust = {
            {
                name = "Launch file",
                type = "codelldb",
                request = "launch",
                program = function()
                    return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
                end,
                cwd = "${workspaceFolder}",
                stopOnEntry = false,
            },
        }

        -- 7. Клавиши для управления отладкой
        vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "DAP: Continue" })
        vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "DAP: Toggle Breakpoint" })
        vim.keymap.set("n", "<leader>dB", function()
            dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
        end, { desc = "DAP: Conditional Breakpoint" })
        vim.keymap.set("n", "<leader>do", dap.step_over, { desc = "DAP: Step Over" })
        vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "DAP: Step Into" })
        vim.keymap.set("n", "<leader>dO", dap.step_out, { desc = "DAP: Step Out" })
        vim.keymap.set("n", "<leader>dC", dap.run_to_cursor, { desc = "DAP: Run to Cursor" })
        vim.keymap.set("n", "<leader>dt", dap.terminate, { desc = "DAP: Terminate" })
        vim.keymap.set("n", "<leader>dr", function()
            require("dap").repl.toggle()
        end, { desc = "DAP: Toggle REPL" })
        vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "DAP: Run Last" })
        vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "DAP: Toggle UI" })
        vim.keymap.set("n", "<leader>de", function()
            require("dapui").eval()
        end, { desc = "DAP: Eval" })
    end,
}
