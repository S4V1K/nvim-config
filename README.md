# nvim-config — шпаргалка по клавишам

`leader` = **пробел**, `localleader` = **`\`**. Popup с подсказками — which-key.
Список собран по факту рантайма (172 активного маппинга), «хитрости» помечены ⚠.

## Поиск файлов / Telescope

| Клавиши | Что |
|---|---|
| `<leader>pf` | найти файл (rg, по всему репо) |
| `<C-p>` | найти файл **по git** ⚠ это НЕ find-files и НЕ нативная история |
| `<leader>pg` | живой grep по содержимому |
| `<leader>ps` | grep строки под курсором |
| `<leader>pt` | type definitions (LSP) ⚠ работает только где сервер отдаёт capability; у **intelephense (PHP) её нет вообще** — в PHP путь `K` → `gd` |

## LSP (буферные клавиши)

Появляются только там, где к буферу прицеплен сервер **с нужной capability**:

| Клавиши | Что | Нюансы |
|---|---|---|
| `gd` | определение | ⚠ это НЕ встроенный дефолт Neovim — добавлен в `lspconfig.lua` |
| `gr` | references | ⚠ нативное семейство `gra/grr/grt/grn/gri/grx` **снято намеренно**: оно заставляло голое `gr` ждать `timeoutlen` |
| `gi` / `gD` | реализация / декларация | у pylsp их нет (нет capability; появятся с clangd, ts_ls…) |
| `K` | hover | тоже не встроено у вас (0.13 дефолт отсутствует) — добавлено |
| `<leader>ca` | code action (n+v) | |
| `<leader>rn` | rename | |
| `<leader>f` | форматирование LSP (n+v) | ⚠ у pylsp форматирования нет — для Python используйте `<leader>cf` (conform) |
| `[d` `]d` `[D` `]D`, `gO`, `<C-w>d` | диагностика / символы файла | штатные дефолты Neovim 0.11+, в конфиге не объявлены — не ищите в спеках |

Python-буфер получает **pylsp + ruff** (pyright исключён в mason-lspconfig — иначе два LSP воюют).

## Flash — «хитрые» режимы

| Клавиши | Режимы | Что |
|---|---|---|
| `s` | n/x/o | прыжок по тексту; в o — оператор: `dsx)` = удалить до метки |
| `S` | n/x/o | прыжок по treesitter-нодам |
| `R` | o/x | поиск паттерна → оператор применяется к **конструкции вокруг** совпадения (`dR foo` = удалить функцию, содержащую foo) |
| `r` | только o | remote flash: оператор работает в **другом окне**, курсор возвращается ⚠ нативные `r`/`R` (замена символа/строки) в normal не тронуты — конфликт был бы только с редким `dr"`-повтором f/t |
| `<C-s>` | cmdline (`/`, `:`) | тумблер fuzzy-режима поиска (по умолчанию включён) ⚠ терминал может съедать C-S; проверить: `/hlos` найдёт «hello» |

⚠ `s`/`S` перекрывают нативные «replace char/line» — замена текста: `c`.

## Treesitter textobjects (x и o режимы)

`af`/`if` функция · `aC`/`iC` класс · `ac`/`ic` условие · `al`/`il` цикл
Использовать как с нативными: `daf`, `vac`, `yif`.
Прыжки (n/x/o): `]f`/`[f` — начало след./пред. функции, `]F`/`[F` — конец.
Бонусом Neovim 0.13 сам даёт `an`/`ian` (нода целиком/внутри) и `]n`/`[n`.

## Harpoon

`<leader>a` — добавить файл · `<C-e>` — меню · `<C-h> <C-t> <C-n> <C-s>` — слоты 1–4 ·
`<C-S-P>` / `<C-S-N>` — prev/next по списку.

⚠ Потери нативных клавиш: `<C-e>` (скролл окна без движения курсора — единственная ощутимая), `<C-h>/<C-n>/<C-s>` (дубли `h`/`n`/`N`).
⚠ `<C-S-P>/<C-S-N>`: старые терминалы не различают Shift — там prev/next могут не дойти (или слиться с `<C-p>` telescope). Kitty/WezTerm/Ghostty + Neovim 0.13 (extended keys) — работают.

## OpenCode (AI)

`<C-A>` — спросить про выделенное · `<C-X>` — выбрать промпт · `go` — добавить range в контекст · `goo` — добавить строку · `<C-S-U>/<C-S-D>` — скролл чата.
⚠ `go` перехвачен (нативное g o — прыжок к placeholder).
Отладка — `:OpenCode` в отдельном сплите.

## Debug (DAP)

`<leader>dc` continue · `db` breakpoint · `dB` условный · `do/di/dO` шаг · `dC` run to cursor · `dt` терминировать · `dr` REPL · `du` UI · `de` eval · `dl` запуск последнего.

Зарегистрированные адаптеры: `codelldb` (rust/c/cpp), `coreclr` (c#), `php` (Xdebug :9003), `pwa-node` (js/ts).
⚠ JS-адаптер объявлен вручную в `dap.lua`: mason-nvim-dap v1 ставит пакет, но `js.lua` в его маппингах нет.

## Тесты (neotest) / Trouble / разное

| Клавиши | Что |
|---|---|
| `<leader>tt` / `<leader>tf` | запуск ближайшего теста / файла |
| `<leader>ts` / `<leader>to` | summary / вывод |
| `<leader>x d D q L l S` | Trouble: диагностика (cwd/буфер), quickfix, location, LSP-источники, символы |
| `<leader>cf` | форматирование буфера (conform) |
| `<leader>u` | Undotree |
| `<leader>pv` | netrw (Ex) в директории |
| `gc` / `gcc` | коммент — **нативное** Neovim 0.10+, плагина нет |
| `:Git` | vim-fugitive (без клавиш, `lazy = false`) |

## Autocompletion (blink.cmp)

Insert: `<Tab>`/`<S-Tab>` — выбор/сниппеты · `<C-n>/<C-p>` — next/prev · `<C-y>` — accept · `<C-Space>` — documentation.
Cmdline (`:` `/`): свои `<C-n>/<C-p>/<Tab>` с fallback — Telescope-промпт это не трогает (буфер, а не cmdline).
⚠ Пин `version = "v1.*"`: blink v2 требует отдельную `saghen/blink.lib` и ломает чистый бут; мигрировать по появлении тега `v2.0.0`.

## Структура конфига

```
init.lua                  → config/{options,autocmds,lazy}.lua (options задаёт leader ДО lazy.setup!)
lua/config/               опции, аутокомманды, bootstrap lazy
lua/plugins/*.lua         всё остальное: имя файла = имя плагина, клавиши в keys=/desc=
lsp/                      конфиги серверов (nvim-lspconfig стиль)
ftplugin/                 per-языковые опции
```

## Внешние зависимости (для чистого бута)

Рантайм ставит сам почти всё (lazy bootstrap → mason → парсеры из списка в спеке treesitter). Нужны снаружи:

- `git`, `curl`, `tar`/`unzip` — bootstrap и mason
- `gcc`/`make` — telescope-fzf-native, LuaSnip, парсеры treesitter
- `node` + `npm` — большинство LSP (ts_ls, intelephense…), js-debug-adapter
- `rg` — Telescope find/grep (жёстко вписан в `find_command`)
- `php` — pint; `python3` + `pip` — pylsp/ruff; `cargo` — не обязателен (blink v1 качает бинарь сам)

Проверено чистым бутом в изолированных `XDG_*` (2026-12): 37 плагинов, 23 пакета mason, 19 парсеров, pylsp+ruff+ts_ls цепляются, ошибок загрузки нет.

## Обновления

`checker` в lazy выключен → ничего само не обновляется. Только `:Lazy Update` руками
(плюс `:LazyHealth`, `:Mason`, `:TSUpdate` по надобности).
