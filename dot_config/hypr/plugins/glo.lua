pcall(function()
	hl.plugin.load("/home/black/dev/clone/gloview/build/gloview.so")
end)
hl.config({
	plugin = {
		gloview = {
			-- layout / main area
			layout = "grid", -- rows | grid | natural
			gap = 36,
			padding = 80,
			padding_top = 40,
			padding_bottom = 70,
			max_scale = 1.0,
			duration = 300,
			preview_round = 14,
			preview_round_power = 2.0, -- 2 = круглые углы, больше = "сквирк"
			blur = 0,
			-- "live" = живое превью (видео/анимации в тайлах), дорого на iGPU;
			-- "snapshot" = статичные кадры, пойманные при открытии (малый GPU)
			preview_mode = "live",

			-- workspace strip
			anchor = "top", -- top | bottom | left | right
			strip_offset = 0,
			strip_height = 150,
			strip_margin = 15,
			strip_gap = 18,
			strip_card_round = 12,

			-- поведение
			focus_follows_mouse = 1,
			scroll_switches_workspace = 0,
			passthrough_keys = 1,
			exit_on_click = 1,
			exit_on_switch = 0,

			-- клавиши внутри овервью
			key_close = "escape",
			key_next_workspace = "grave",
			key_prev_workspace = "shift+grave",
			key_activate = "enter",
			key_close_window = "",
			key_left = "left",
			key_right = "right",
			key_up = "up",
			key_down = "down",
			key_desktop = "shift",
			key_all_workspaces = "a",
			key_workspace = "1,2,3,4,5,6,7,8,9,0",
			key_workspace_mode = "jump", -- switch
			alt_tab_modifier = "super",
			alt_tab_commit_on_release = 1, -- 1: отпустил super -> фокус на выбранном и выход | 0: отпускание ничего не делает
			alt_tab_mode = "smart", -- smart: сначала последнее активное окно (настоящая системная история фокуса) | linear: по кругу

			-- область показа / состав стрипа
			show_all_workspaces = 0,
			strip_empty_mode = "neighbors", -- show | neighbors | hide
			show_special = 0,
			strip_all_card = 1,
			drag_to_swap = 1,
			switch_on_drop = 1,
			switch_on_new_workspace = 1,
			new_workspace_mode = "fill", -- fill: "+" занимает первый свободный номер | linear: всегда после последнего существующего

			-- слои поверх (бары, уведомления)
			hide_top_layers = 0,
			hide_overlay_layers = 0,
			above_namespaces = "",
			debug_logs = 0,

			-- рамки фокуса — толщина настраивается здесь, цвет и источник схемы — в блоке ниже

			-- ===================================================================
			-- Цвета и импорт схемы
			-- ===================================================================
			-- ОДНО поле на цвет. Значение — строка, и это либо:
			--   "0xAARRGGBB"  (или "0xRRGGBB" / "#AARRGGBB" / "#RRGGBB" / голый hex без
			--                  префикса) — обычный ручной цвет, как раньше
			--   "primary"        -> general:col.active_border
			--   "secondary"      -> general:col.inactive_border
			--   "error"/"danger" -> group:col.border_locked_active
			--   "group_active"   -> group:col.border_active
			--   "group_inactive" -> group:col.border_inactive
			-- Альфа при использовании роли берётся из дефолта опции; чтобы задать свою —
			-- допишите ":XX" (2 hex-цифры) через двоеточие, например "primary:cc".
			-- Никакого отдельного <имя>_source больше нет — одно поле решает всё.
			-- В вашем noctalia.lua:
			--   general.col.active_border         = primary   (#d1bcfd, фиолетовый акцент)
			--   general.col.inactive_border        = surface   (#141218, почти чёрный)
			--   group.col.border_locked_active     = error     (красный/оранжевый — под "danger")

			-- --- рамки окон-превью ---
			hover_border_size = 1,
			select_border_size = 1,
			hover_border = "primary", -- рамка при наведении — акцент схемы
			select_border = "primary", -- рамка клавиатурного выбора (Alt-Tab) — тоже акцент
			-- show_border/border_color — доп. постоянная рамка на КАЖДОМ превью (не только на
			-- фокусе); сейчас выключена. Включить и тоже подключить к схеме:
			-- show_border = 1,
			-- border_size = 2,
			-- border_color = "secondary",

			-- --- полоса воркспейсов (стрип) ---
			strip_band_color = "primary", -- едва заметная лента — акцент тут обычно лишний
			strip_card_color = "0x3a0e131c", -- неактивная карточка — нейтральный тёмный фон
			strip_active_color = "secondary", -- заливка активной карточки — из схемы
			strip_active_border = "primary", -- обводка активной карточки — акцент
			strip_hover_border = "hover", -- обводка карточки под курсором — акцент
			strip_plus_color = "primary", -- глиф "+" — акцент
			strip_all_color = "primary", -- глиф "все воркспейсы" — акцент

			-- --- кнопки закрытия (окна и целого воркспейса, один ключ на оба) ---
			close_button_color = "error", -- красный — семантика "опасное действие", обычно
			-- НЕ должен зависеть от акцента темы. Если ваша
			-- схема реально красит group:col.border_locked_active
			-- в красный/оранжевый — можно смело: close_button_color = "error"
			close_button_visibility = "always", -- shift: только в desktop-режиме | always: всегда видны
			close_button_icon = "✕",
			close_button_size = 0.7,
			close_button_position = "top-right", -- top-right | top-left | bottom-right | bottom-left

			-- --- фон/тень (обычно нейтральные, не завязаны на акцент) ---
			backdrop_color = "0x73070a10",
			shadow_color = "0x70000000",
		},
	},
})
-- глобальные диспетчеры (не завязаны на pcall выше — регистрируются независимо)
hl.bind("SUPER + grave", hl.plugin.gloview.toggle)
hl.bind("SUPER + escape", hl.plugin.gloview.desktop)

-- было "SUPER + TAB -> allworkspaces". Теперь alttab: закрыт -> открывает в all-workspaces
-- сразу на предыдущем окне; открыт -> повторный TAB (super всё ещё зажат) двигает выбор дальше;
-- отпускание super коммитит (фокус + выход), см. alt_tab_modifier="super" выше.
hl.bind("SUPER + TAB", hl.plugin.gloview.alttab)
hl.bind("SUPER + SHIFT+TAB", hl.plugin.gloview.alttabback)
