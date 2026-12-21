return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        preset = "helix", -- окно появится справа

        spec = {
            -- Trouble
            { "<leader>x", group = "Trouble" },
            { "<leader>xd", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics" },
            { "<leader>xD", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics" },
            { "<leader>xS", "<cmd>Trouble symbols toggle<cr>", desc = "Symbols" },
            { "<leader>xl", "<cmd>Trouble lsp toggle<cr>", desc = "LSP" },
            { "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List" },
            { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List" },

            -- DAP (отладка)
            { "<leader>d", group = "Debug (DAP)" },
            { "<leader>dc", desc = "Continue" },
            { "<leader>db", desc = "Toggle Breakpoint" },
            { "<leader>dB", desc = "Conditional Breakpoint" },
            { "<leader>do", desc = "Step Over" },
            { "<leader>di", desc = "Step Into" },
            { "<leader>dO", desc = "Step Out" },
            { "<leader>dC", desc = "Run to Cursor" },
            { "<leader>dt", desc = "Terminate" },
            { "<leader>dr", desc = "Toggle REPL" },
            { "<leader>dl", desc = "Run Last" },
            { "<leader>du", desc = "Toggle UI" },
            { "<leader>de", desc = "Eval" },

            -- Neotest
            { "<leader>t", group = "Test (Neotest)" },
            { "<leader>tt", desc = "Run nearest test" },
            { "<leader>tf", desc = "Run file" },
            { "<leader>to", desc = "Show output" },
            { "<leader>ts", desc = "Toggle summary" },

            -- Telescope
            { "<leader>p", group = "Telescope" },
            { "<leader>pf", desc = "Find files" },
            { "<leader>ps", desc = "Grep string" },
            { "<leader>pg", desc = "Live grep" },

            -- Harpoon
            { "<leader>a", desc = "Harpoon: add file" },

            -- Flash
            { "s", desc = "Flash jump" },
            { "S", desc = "Flash Treesitter" },
            { "r", desc = "Remote Flash" },
            { "R", desc = "Treesitter Search" },

            -- Netrw
            { "<leader>pv", desc = "Open netrw (Ex)" },
        },
    },
}
