-- lua/plugins/treesitter-textobjects.lua
-- main-ветка: без configs-модуля, setup настраивает поведение,
-- клавиши объявляются вручную через select/move API
return {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    config = function()
        local select = require("nvim-treesitter-textobjects.select")
        local move = require("nvim-treesitter-textobjects.move")

        require("nvim-treesitter-textobjects").setup({
            select = {
                lookahead = true, -- как targets.vim: скурсором внутри объекта тоже сработает
            },
            move = {
                set_jumps = true, -- прыжки попадают в jumplist (<C-o>)
            },
        })

        -- Семантические текстобъекты. Клавиши проверены: в n/x/o свободны.
        -- Заглавные суффиксы — крупные конструкции, строчные — мелкие,
        -- чтобы не ломать привычные a(/i( и т.п.
        local objects = {
            { "af", "@function.outer", "function (outer)" },
            { "if", "@function.inner", "function (inner)" },
            { "aC", "@class.outer", "class (outer)" },
            { "iC", "@class.inner", "class (inner)" },
            { "ac", "@conditional.outer", "conditional (outer)" },
            { "ic", "@conditional.inner", "conditional (inner)" },
            { "al", "@loop.outer", "loop (outer)" },
            { "il", "@loop.inner", "loop (inner)" },
        }
        for _, o in ipairs(objects) do
            vim.keymap.set({ "x", "o" }, o[1], function()
                select.select_textobject(o[2], "textobjects")
            end, { desc = "TS textobject: " .. o[3] })
        end

        -- Прыжки между функциями. [m/]m не трогали — они штатные,
        -- а эти пары работают через treesitter-запросы для всех языков.
        local moves = {
            { "]f", "next_start", "следующая функция (начало)" },
            { "[f", "previous_start", "предыдущая функция (начало)" },
            { "]F", "next_end", "следующая функция (конец)" },
            { "[F", "previous_end", "предыдущая функция (конец)" },
        }
        for _, mv in ipairs(moves) do
            vim.keymap.set({ "n", "x", "o" }, mv[1], function()
                move["goto_" .. mv[2]]("@function.outer", "textobjects")
            end, { desc = "TS: " .. mv[3] })
        end
    end,
}
