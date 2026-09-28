# dots

Мои конфиги — это **chezmoi source dir** (`sourceDir = "~/dev/me/dots"`).
Портируется на чистую установку без ручной возни.

## Переустановка: три шага

### 1. Домашняя часть — chezmoi

```sh
git clone <этот-репозиторий> ~/dev/me/dots
mkdir -p ~/.config/chezmoi
echo 'sourceDir = "~/dev/me/dots"' > ~/.config/chezmoi/chezmoi.toml
chezmoi apply
```

Строку конфига пишем руками только один раз — chezmoi должен откуда-то
узнать, откуда брать source dir; сам файл версионируется в
`dot_config/chezmoi/chezmoi.toml` и дальше chezmoi поддерживает его сам.

Запасной вариант без chezmoi:

```sh
cd ~/dev/me/dots
for f in dot_*; do
    dest="$HOME/.${f#dot_}"
    if [ -d "$f" ]; then mkdir -p "$dest" && cp -a "$f/." "$dest/"; else cp -a "$f" "$dest"; fi
done
```

### 2. Приоритеты (ananicy) — один скрипт

```sh
./setup-ananicy.sh
```

Ставит `ananicy-cpp`, сносит `cachyos-ananicy-rules`, раскладывает файлы
`~/.config/ananicy/*` из репозитория, подключает симлинги в `/etc/ananicy.d`,
ставит drop-in `ProtectHome=read-only`, перезапускает демона и проверяет
правила на свежих процессах. Идемпотентен — повторный запуск это перепроверка.

### 3. edgepad

```sh
~/dev/me/edgepad/install.sh
```

Бинарь в `~/.local/bin`, udev-правила, user service. Автостарт демона и noctalia —
из `dot_config/hypr/config/execs.lua` (уже здесь).

## .chezmoiignore: что `chezmoi apply` НЕ трогает

- `README.md`, `setup-ananicy.sh` — документация и скрипт, не dotfiles;
- `etc` — chezmoi не различает назначения: обычный apply утащил бы
  системные файли в `~/etc`, а `--destination /` заодно разнёс бы `/.config`
  (из-за `dot_config/`). Системные части применяются отдельно:
  `setup-ananicy.sh` для ananicy, остальное вручную/rsync.

## Что где лежит

| Путь | Что |
|---|---|
| `dot_config/ananicy/rules/` | **исходники правил** |
| `dot_config/ananicy/ananicy.conf` | конфиг демона (частота сканов, логирование) |
| `dot_config/chezmoi/chezmoi.toml` | конфиг chezmoi (sourceDir) |
| `etc/ananicy.d/` | симлинги `/etc → ~/.config/ananicy/*` (создаёт скрипт) |
| `etc/systemd/system/ananicy-cpp.service.d/home-rules.conf` | drop-in `ProtectHome=read-only` — без него демон не видит `/home` и правила молча не применяются |
| `dot_config/hypr/config/execs.lua` | автостарт: edgepad daemon, noctalia |
| `dot_config/edgepad/hypr-edgepad.toml` | продовый конфиг edgepad |
| `setup-ananicy.sh` | настройка приоритетов с нуля |

## Правило правок

Правишь в **репозитории** (`~/dev/me/dots/dot_config/ananicy/...`), потом:

```sh
chezmoi apply ~/.config/ananicy     # или ./setup-ananicy.sh
sudo systemctl restart ananicy-cpp
```

Жить правкой напрямую в `~/.config/ananicy/` можно, но тогда `chezmoi status`
покажет расхождение и следующий apply правку затрёт — источник истины тут.

## Правила: что с чем

- `greetd` → nice **0**, BE4. Стоковое правило кечиос давало `Launcher`
  (nice 16 + idle) и **наследовалось всей сессией** — отсюда вялый курсор.
- `edgepad`, `noctalia`, `Xwayland`, `keyd`, `pipewire*`, `wireplumber` → **−12**.
- `node` (vicinae/noctalia UI) → **−4**, а не 16 + SCHED_IDLE.
- `cargo`, `rustc`, `cc1`, `make`, `ninja`… → **10**: сборки уступают десктопу.
- `NetworkManager`, `bluetoothd` → **10**, а не 16 + idle.

Проверка после правки: `./setup-ananicy.sh` гоняет пробы (greetd→0, cargo→10,
foot→−4, pipewire→−12) на свежих процессах.

`pacman -Dk` после удаления `cachyos-ananicy-rules` жалуется на зависимость
`cachyos-settings` — нормально, сам пакет на правила не ссылается.
