# dots

Мои конфиги. Портируется на чистую установку без ручной возни.

## Переустановка: три шага

### 1. Домашняя часть

```sh
git clone <этот-репозиторий> ~/dev/me/dots
cd ~/dev/me/dots
for f in dot_*; do
    dest="$HOME/.${f#dot_}"
    if [ -d "$f" ]; then mkdir -p "$dest" && cp -a "$f/." "$dest/"; else cp -a "$f" "$dest"; fi
done
```

Файлы с префиксом `dot_` уезжают в `~/` (`dot_config` → `~/.config`,
`dot_bashrc` → `~/.bashrc` и т.д.).

### 2. Приоритеты (ananicy) — один скрипт

```sh
./setup-ananicy.sh
```

Ставит `ananicy-cpp`, сносит `cachyos-ananicy-rules`, подключает правила
симлингами из этого репо, ставит drop-in `ProtectHome=read-only`, перезапускает
демона и проверяет всё на живых процессах. Идемпотентен, повторный запуск —
просто перепроверка.

### 3. edgepad

```sh
~/dev/me/edgepad/install.sh
```

Бинарь в `~/.local/bin`, udev-правила, user service. Автостарт демона и noctalia
— из `dot_config/hypr/config/execs.lua` (уже здесь).

## Что где лежит

| Путь | Что |
|---|---|
| `dot_config/ananicy/rules/` | **исходники правил** — править тут, потом `sudo systemctl restart ananicy-cpp` |
| `dot_config/ananicy/ananicy.conf` | конфиг демона (частота сканов, логирование) |
| `etc/ananicy.d/` | симлинги: `00-types.types`, `ananicy.conf`, `01-custom/*.rules` → хомяк → этот репо |
| `etc/systemd/system/ananicy-cpp.service.d/home-rules.conf` | drop-in `ProtectHome=read-only` — без него демон не видит `/home` и правила из хомяка молча не применяются |
| `dot_config/hypr/config/execs.lua` | автостарт: edgepad daemon, noctalia |
| `dot_config/edgepad/hypr-edgepad.toml` | продовый конфиг edgepad |

## Правила: что с чем

- `greetd` → nice **0**, BE4. Стоковый кечиос-правило давал `Launcher`
  (nice 16 + idle) и **наследовалось всей сессией** — отсюда вялый курсор.
- `edgepad`, `noctalia`, `Xwayland`, `keyd`, `pipewire*`, `wireplumber` → **−12**.
- `node` (vicinae/noctalia UI) → **−4**, а не 16 + SCHED_IDLE.
- `cargo`, `rustc`, `cc1`, `make`, `ninja`… → **10**: сборки уступают десктопу.
- `NetworkManager`, `bluetoothd` → **10**, а не 16 + idle.

Проверка после правки: `./setup-ananicy.sh` (пробы) или вручную — свежий
процесс под именем правила получает нужный nice за пару секунд.

`pacman -Dk` после удаления `cachyos-ananicy-rules` жалуется на зависимость
`cachyos-settings` — нормально, сам пакет на правила не ссылается.
