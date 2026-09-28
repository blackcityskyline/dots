---@meta
-------------------------------------------------------------------------------
-- OXWM config — аналог твоего Hyprland-сетапа, но под X11
-- ~/.config/oxwm/config.lua, перезагрузка: Mod+Shift+R
-------------------------------------------------------------------------------
---@module 'oxwm'

local home = os.getenv("HOME")

-------------------------------------------------------------------------------
-- Модификаторы (OXWM принимает массив строк, не "Mod4+Shift" одной строкой)
-------------------------------------------------------------------------------
local Mod          = { "Mod4" }             -- SUPER
local ModShift     = { "Mod4", "Shift" }
local ModCtrl      = { "Mod4", "Control" }  -- аналог Mainmod2 в hyprland
local ModCtrlShift = { "Mod4", "Control", "Shift" }
local Alt          = { "Mod1" }
local AltShift     = { "Mod1", "Shift" }
local AltCtrl      = { "Mod1", "Control" }  -- аналог altMod2
-- "Menu" в X11 — обычная клавиша, не модификатор. Чтобы биндить на неё, как в
-- твоём niri-конфиге, ремапим через setxkbmap (см. автостарт ниже) в Mod5.
local Mod5         = { "Mod5" }

-------------------------------------------------------------------------------
-- Переменные / команды (аналог variables.lua)
-------------------------------------------------------------------------------
local vars = {
    terminal    = "alacritty",       -- foot — только Wayland, на X11 не запустится
    filemanager = "nautilus -w",
    browser     = "zen-browser",
    telegram    = "Telegram",
    vpn         = "karing",

    -- grim/slurp/wl-copy — Wayland-only, X11-аналог: maim+xclip
    scr_area = "maim -s | xclip -selection clipboard -t image/png",
    scr_full = "maim | xclip -selection clipboard -t image/png",

    -- эти скрипты у тебя уже есть под Hyprland — если внутри они не дергают
    -- ничего wayland-специфичного (amixer/pactl/brightnessctl), заработают как есть
    audioctl     = home .. "/bin/hypr/audioctl",
    backlightctl = home .. "/bin/hypr/backlightctl",
}

-------------------------------------------------------------------------------
-- Базовые настройки
-------------------------------------------------------------------------------
oxwm.set_terminal(vars.terminal)
oxwm.set_modkey("Mod4")
oxwm.set_tags({ "1", "2", "3", "4", "5", "6", "7", "8", "9" })
oxwm.set_floating_position("center")

-------------------------------------------------------------------------------
-- Рамки (аналог general.col.active_border / inactive_border)
-------------------------------------------------------------------------------
-- В Hyprland border_size = 0 — фокус читался через blur/opacity компоситора.
-- На X11/dwm-модели голый inactive-dim из picom иногда мало заметен на глаз,
-- поэтому тут тонкая рамка тех же цветов. Хочешь 1:1 как в hyprland —
-- поставь set_width(0) и полагайся только на picom (inactive-dim + shadow).
oxwm.border.set_width(2)
oxwm.border.set_focused_color("#565f89")   -- = rgb(565f89) active_border
oxwm.border.set_unfocused_color("#2e2e34") -- = rgb(2E2E34) inactive_border

-------------------------------------------------------------------------------
-- Гапсы (аналог general.gaps_in=4 / gaps_out=6)
-------------------------------------------------------------------------------
oxwm.gaps.set_enabled(true)
oxwm.gaps.set_inner(4, 4)
oxwm.gaps.set_outer(6, 6)
oxwm.gaps.set_smart(true)

-------------------------------------------------------------------------------
-- Layout symbols
-------------------------------------------------------------------------------
oxwm.set_layout_symbol("tiling", "[T]")
oxwm.set_layout_symbol("normie", "[F]")
oxwm.set_layout_symbol("tabbed", "[=]")

-------------------------------------------------------------------------------
-- Window Rules (аналог windows.lua)
-------------------------------------------------------------------------------
-- ⚠ rule.add матчит class/instance/title ТОЧНО, без regex и без "a|b|c" —
--   на каждое приложение отдельное правило. Значения проверяй через
--   `xprop` (клик по окну, смотри WM_CLASS(STRING) = "instance", "class").
--   Абсолютный move/size, как в hyprland (move={230,85} size={900,550}),
--   через rule.add не задать — только floating true/false. Если нужна
--   именно фиксированная позиция для панелей — глянь про devilspie2 в чате.

oxwm.rule.add({ instance = "gimp", floating = true })

-- Системные панели — floating (позиционируй руками mod+ЛКМ/ПКМ)
oxwm.rule.add({ class = "Pavucontrol", floating = true })
oxwm.rule.add({ class = "qt5ct", floating = true })
oxwm.rule.add({ class = "qt6ct", floating = true })

-- Network / Bluetooth — подставь реальные class из xprop под свои апплеты
oxwm.rule.add({ class = "Blueman-manager", floating = true })
oxwm.rule.add({ class = "Nm-connection-editor", floating = true })

-- Медиапросмотрщики
oxwm.rule.add({ class = "feh", floating = true })
oxwm.rule.add({ class = "imv", floating = true })
oxwm.rule.add({ class = "Gwenview", floating = true })

-- mpv / vlc / haruna
oxwm.rule.add({ instance = "mpv", floating = true })
oxwm.rule.add({ class = "vlc", floating = true })
oxwm.rule.add({ class = "haruna", floating = true })

-- Picture-in-Picture по заголовку, как в hyprland
oxwm.rule.add({ title = "Picture-in-Picture", floating = true })

-- Игры
oxwm.rule.add({ class = "Minecraft", floating = true })

-- discord / telegram / kdenlive / heroic / ytmusic в hyprland были float=false
-- (тайлятся) — это и есть поведение по умолчанию, отдельных правил не нужно.

-------------------------------------------------------------------------------
-- Статус-бар
-------------------------------------------------------------------------------
-- Цвета генерятся `noctalia theme` из текущих обоев в ~/.config/oxwm/colors.lua
-- (см. noctalia-x11-templates.toml, [theme.templates.user.oxwm]),
-- тут просто безопасный фолбэк на случай,
-- если файл ещё не сгенерирован (первый запуск / обои ещё не ставили).
local ok, generated = pcall(require, "colors")
local colors = ok and generated or {
    fg       = "#c0caf5",
    bg       = "#1a1b26",
    accent   = "#565f89", -- = active_border из hyprland
    inactive = "#2e2e34", -- = inactive_border из hyprland
    red      = "#f7768e",
    green    = "#9ece6a",
    cyan     = "#0db9d7",
}

oxwm.bar.set_font("monospace:style=Bold:size=10")

oxwm.bar.set_scheme_normal(colors.fg, colors.bg, colors.inactive)
oxwm.bar.set_scheme_occupied(colors.accent, colors.bg, colors.accent)
oxwm.bar.set_scheme_selected(colors.cyan, colors.bg, colors.accent)
oxwm.bar.set_scheme_urgent(colors.red, colors.bg, colors.red)

oxwm.bar.set_blocks({
    oxwm.bar.block.datetime({
        format = "{}",
        date_format = "%a, %d %b — %H:%M",
        interval = 30,
        color = colors.cyan,
        underline = true,
    }),
    oxwm.bar.block.static({ text = " │ ", interval = 999999999, color = colors.inactive }),
    oxwm.bar.block.ram({
        format = "RAM {used}/{total} GB",
        interval = 5,
        color = colors.accent,
        underline = true,
    }),
    oxwm.bar.block.static({ text = " │ ", interval = 999999999, color = colors.inactive }),
    oxwm.bar.block.battery({
        format = "Bat {}%",
        charging = "⚡ {}%",
        discharging = "🔋 {}%",
        full = "✓ {}%",
        interval = 30,
        color = colors.green,
        underline = true,
    }),
})

-------------------------------------------------------------------------------
-- Keybindings (аналог keybinds.lua)
-------------------------------------------------------------------------------

-- Запуск приложений
oxwm.key.bind(Mod, "Return", oxwm.spawn_terminal())
oxwm.key.bind(Mod, "E", oxwm.spawn(vars.filemanager))
oxwm.key.bind(Mod, "B", oxwm.spawn(vars.browser))
oxwm.key.bind(Mod, "T", oxwm.spawn(vars.telegram))
oxwm.key.bind(Mod, "I", oxwm.spawn({ "alacritty", "-e", "wiremix" }))
oxwm.key.bind(Mod, "V", oxwm.spawn(vars.vpn))
oxwm.key.bind(Mod, "W", oxwm.spawn(home .. "/bin/others/wallpaper-random")) -- обои (feh) + пересборка темы (noctalia theme)

-- Управление окном
oxwm.key.bind(Mod, "Q", oxwm.client.kill())
oxwm.key.bind(ModShift, "F", oxwm.client.toggle_fullscreen())
oxwm.key.bind(ModShift, "Space", oxwm.client.toggle_floating())

-- Фокус — OXWM работает по модели master/stack, а не directional (l/r/u/d),
-- как dwindle в hyprland, поэтому только "следующее/предыдущее" в стеке.
oxwm.key.bind(Mod, "J", oxwm.client.focus_stack(1))
oxwm.key.bind(Mod, "K", oxwm.client.focus_stack(-1))

-- Перемещение окна в стеке (аналог swap, тоже не directional)
oxwm.key.bind(ModShift, "J", oxwm.client.move_stack(1))
oxwm.key.bind(ModShift, "K", oxwm.client.move_stack(-1))

-- Layout — тут нет прямого resize окна (нет такого API), только master factor
oxwm.key.bind(Mod, "H", oxwm.set_master_factor(-5))
oxwm.key.bind(Mod, "L", oxwm.set_master_factor(5))
oxwm.key.bind(Mod, "Comma_Inc", oxwm.inc_num_master(1)) -- переименуй биндинг по вкусу
oxwm.key.bind(Mod, "P", oxwm.inc_num_master(-1))
oxwm.key.bind(Mod, "N", oxwm.layout.cycle())
oxwm.key.bind(Mod, "F", oxwm.layout.set("normie")) -- дефолт OXWM: F = floating layout
oxwm.key.bind(Mod, "C", oxwm.layout.set("tiling"))  -- дефолт OXWM: C = tiling layout

-- Теги (workspaces)
for i = 1, 9 do
    oxwm.key.bind(Mod, tostring(i), oxwm.tag.view(i - 1))
    oxwm.key.bind(ModShift, tostring(i), oxwm.tag.move_to(i - 1))
    oxwm.key.bind(ModCtrl, tostring(i), oxwm.tag.toggleview(i - 1))       -- combo view
    oxwm.key.bind(ModCtrlShift, tostring(i), oxwm.tag.toggletag(i - 1))  -- sticky на неск. тегов
end

-- Система
oxwm.key.bind(ModShift, "Q", oxwm.quit())
oxwm.key.bind(ModShift, "R", oxwm.restart())
oxwm.key.bind(Mod5, "KP_Home", oxwm.quit()) -- аналог твоего menuMod+KP_Home в hyprland

-- Скриншоты (X11-замена grim/slurp/wl-copy)
oxwm.key.bind(Alt, "S", oxwm.spawn({ "sh", "-c", vars.scr_area }))
oxwm.key.bind(AltCtrl, "S", oxwm.spawn({ "sh", "-c", vars.scr_full }))

-- Медиа
oxwm.key.bind({}, "XF86AudioNext", oxwm.spawn("playerctl next"))
oxwm.key.bind({}, "XF86AudioPlay", oxwm.spawn("playerctl play-pause"))
oxwm.key.bind({}, "XF86AudioPause", oxwm.spawn("playerctl play-pause"))
oxwm.key.bind({}, "XF86AudioPrev", oxwm.spawn("playerctl previous"))

-- Громкость
oxwm.key.bind({}, "XF86AudioRaiseVolume", oxwm.spawn(vars.audioctl .. " up"))
oxwm.key.bind({}, "XF86AudioLowerVolume", oxwm.spawn(vars.audioctl .. " down"))
oxwm.key.bind({}, "XF86AudioMute", oxwm.spawn(vars.audioctl .. " mute"))

-- Яркость (Menu -> Mod5, ремаплен ниже автостартом)
oxwm.key.bind(Mod5, "F6", oxwm.spawn(vars.backlightctl .. " up"))
oxwm.key.bind(Mod5, "F5", oxwm.spawn(vars.backlightctl .. " down"))
oxwm.key.bind(Mod5, "F7", oxwm.spawn(vars.backlightctl .. " saver"))

-- Vicinae — если он вообще заведётся на X11 (не факт, проверь), порт биндов:
oxwm.key.bind(Mod, "D", oxwm.spawn("vicinae toggle"))
oxwm.key.bind(Mod5, "C", oxwm.spawn("vicinae 'vicinae://launch/clipboard/history?toggle=true'"))
-- Mod+C занят под tiling-layout (см. выше) — поэтому клипборд переехал на Mod5+C

-------------------------------------------------------------------------------
-- Автостарт (аналог execs.lua, без Noctalia)
-------------------------------------------------------------------------------

-- Ремап Menu -> Mod5, чтобы биндить на него как в твоём niri-конфиге
oxwm.autostart("setxkbmap -option lv3:menu_switch")

-- Восстановить обои с прошлой сессии (feh сам пишет ~/.fehbg при каждой смене)
oxwm.autostart("sh -c '[ -f " .. home .. "/.fehbg ] && " .. home .. "/.fehbg'")

-- Компоситор — обязателен, без него не будет ни blur, ни shadow, ни rounding
oxwm.autostart("picom --config " .. home .. "/.config/picom/picom.conf")

-- Точное позиционирование floating-окон: move/size/pin/always-on-top
-- (аналог move={}/size={}/pin=true из windows.lua), скрипты лежат
-- в ~/.config/devilspie2/*.lua
oxwm.autostart("devilspie2")

-- Жесты тачпада (аналог gestures.lua). Юзер должен быть в группе `input`:
-- sudo gpasswd -a $USER input
oxwm.autostart("libinput-gestures start")

-- Буфер обмена (замена wl-paste --watch cliphist store, который Wayland-only)
oxwm.autostart("clipmenud") -- пакет clipmenu, либо copyq/greenclip на вкус

-- Автоблокировка (замена hypridle, который Wayland-only)
-- oxwm.autostart("xss-lock -- i3lock-color ...")  -- раскомментируй и настрой под себя

-- Уведомления, апплеты, обои — подставь свои бинарники
oxwm.autostart("dunst")
-- oxwm.autostart("nm-applet")
-- oxwm.autostart("blueman-applet")
oxwm.autostart(home .. "/bin/others/bt_autoconnect.sh")
-- oxwm.autostart("feh --bg-scale " .. home .. "/path/to/wallpaper.jpg")

oxwm.autostart(home .. "/.local/bin/greeting daemon")
