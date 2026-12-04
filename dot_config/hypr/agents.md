# Hyprland config (Lua)

Hyprland 0.57 native Lua config. Entry point: `hyprland.lua`. Нет `hyprland.conf`; API — глобальный `hl` (`hl.config`, `hl.bind`, `hl.monitor`, `hl.window_rule`, `hl.plugin`). Стабы: `/usr/share/hypr/stubs/hl.meta.lua`.

## Структура

```
hyprland.lua          главный файл, только порядок require
config/               основные модули, один файл = одна тема
  monitors env execs variables appearance windows layers workspaces
  plugins keybinds wm gestures input misc shell-default
plugins/              Lua-обёртки плагинов + .so / подпапки
animations/           пресеты анимаций; грузится только active.lua
dms/                  автогенерируется DankMaterialShell
dch/  dch.lua         палитра DCH (Material 3) + apply_theme
capsule/              палитра Capsule (сейчас не подключена)
hyprpaper.conf        конфиг hyprpaper, не Hyprland
hyprtoolkit.conf      конфиг hyprtoolkit, не Hyprland
```

`hyprland.lua.backup*`, `.anim_state`, `.blur_state`, `animations/*.lua` кроме `active.lua` — не загружаются автоматически.

## Модульность

- `config/*.lua` подключаются через `require("config/name")` в `hyprland.lua`.
- Порядок важен: поздний `hl.config` переопределяет ранний, у window rules побеждает последнее совпадение.
- Общие команды/пути — `config/variables.lua` (возвращает таблицу): `local v = require("config/variables")`.
- Новый модуль: создать `config/foo.lua`, добавить `require("config/foo")` в нужное место `hyprland.lua`.
- `dms/*` и `dch/*` грузятся в конце, чтобы перекрывать ручные настройки. Файлы с пометкой auto-generated не редактировать вручную.
- `animations/active.lua` — генерируется расширением vicinae `hypr` (состояние в `.anim_state`), грузится последним через `dofile`. Пресеты в `animations/` — источник для генератора, не для require.
- `hl.animation` хранит последнее значение на leaf: после `active.lua` ни одного `hl.animation`. Значения — `hyprctl animations` (`getoption animations:*` → `no such option`).
- Бинды: `hl.bind("SUPER + X", hl.dsp.exec_cmd("..."), { description = "..." })`; description обязателен для keymap-плагина. Внутри плагинов — `hl.plugin.<name>.<fn>`.
- `config/wm.lua` — нативная замена pyprland (scratchpads, layout center, stash, follow focus, zoom). Экспортирует `_G.hyprwm`; жесты hyprpad и кнопки hyprbars зовут его через `hyprctl eval 'hyprwm.<fn>()'` (тот же Lua-стейт).

## Подключение плагина

1. Положить `.so` в `plugins/<name>/` (или использовать путь сборки, как `/home/black/dev/...`).
2. Создать `plugins/<name>.lua`:

```lua
pcall(function()
    hl.plugin.load("/home/black/.config/hypr/plugins/<name>/<name>.so")
end)

hl.config({ plugin = { <name> = { --[[ опции ]] } } })

hl.bind("SUPER + X", hl.plugin.<name>.toggle, { description = "..." })
```

3. Включить в `config/plugins.lua`: `require("plugins/<name>")`.
4. Проверить: `hyprctl plugin list`.

Правила:

- `hl.plugin.load` оборачивать в `pcall`, иначе отсутствующий `.so` ломает весь конфиг.
- Отключение — закомментировать `require`, не удалять файл.
- Чисто Lua-модули (пример `plugins/mousetrap.lua`) не грузят `.so`: `require("../plugins/mousetrap.init").setup({...})`, затем `.bind()` / `.start()`.
- Пути к `.so` абсолютные; пересборка — `hyprctl plugin unload <path>` + `hyprctl plugin load <path>`. Правки Lua — `hyprctl reload`.
- `hyprpm`-плагины отдельно: `hyprpm list`, `hyprpm reload -n`.
- `hyprpad`: конфиг `plugins/hyprpad.lua`, `.so` `~/dev/me/hyprpad/build/hyprpad.so`. Статус — `hyprctl hyprpadstatus`, устройства — `hyprctl hyprpaddevices`, сглаживание — `hyprctl hyprpad-smooth <0..1|off>`. `hyprctl eval` печатает `ok` и при отклонённом `setup()`; причину брать из `config error:` в статусе.

## Сессия

- Рестарт сессии (убивает приложения) — `hypr-session-restart`, проверка без рестарта — `hypr-session-restart --check`.
- `HYPRLAND_INSTANCE_SIGNATURE` из shell устаревает после рестарта, тогда `hyprctl` бьёт в мёртвый инстанс. Подпись брать по pid:

```bash
sig=$(for f in /run/user/1000/hypr/*/hyprland.lock; do p=$(head -1 "$f"); kill -0 "$p" 2>/dev/null && basename "$(dirname "$f")"; done | head -1)
```

## Осторожно

- Не менять порядок require без причины: влияет на переопределения.
- Не редактировать `dms/colors.lua`, `dms/cursor.lua`, `dms/input.lua`, `dms/outputs.lua`, `dms/layout.lua`, `dms/windowrules.lua`, `dch/*`, `dch.lua` — перезапишутся.
- В `dms/binds-user.lua` можно переопределять стоковые бинды: `hl.unbind(...)`, затем свой `hl.bind(...)`.
- Ошибки: `hyprctl reload`, затем `hyprctl configerrors`. Логи плагинов в `hyprland.log` могут не попадать — смотреть статус плагина.
