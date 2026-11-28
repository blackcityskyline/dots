# dots

Мои конфиги — это **chezmoi source dir** (`sourceDir = "~/dev/me/dots"`).
Портируется на чистую установку без ручной возни.

## Переустановка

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

### 2. Системные файлы

`etc/` намеренно исключён из `chezmoi apply` (см. `.chezmoiignore`), чтобы
утилита не разложила системные файлы по `$HOME`. Применять отдельно:

```sh
sudo rsync -a etc/ /
sudo chown root:root /etc/sudoers.d/*
sudo chmod 440 /etc/sudoers.d/*
sudo mkinitcpio -P
sudo grub-mkconfig -o /boot/grub/grub.cfg   # если правился etc/default/grub
```

`chmod 440` обязателен: sudo игнорирует файлы в `sudoers.d` с более
широкими правами, а git не хранит режим 0440.

В `etc/` только реально изменённые файлы: grub, mkinitcpio, pacman, tlp,
sddm, samba, keyd, udev, modprobe, sysctl, polkit, sudoers, pam/greetd.
Дампы `/etc/pam.d` из старой версии репозитория удалены — там был
нетронутый копипаст всей системы, который только шумел в диффах.

### 3. Audio (PipeWire + WirePlumber)

```sh
systemctl --user daemon-reload
systemctl --user enable --now pipewire.socket pipewire-pulse.socket wireplumber.service
systemctl --user enable --now mic-gain.service
```

| Путь | Что |
|---|---|
| `dot_config/pipewire/pipewire.conf.d/` | квантум и две mic-шины (RNNoise) |
| `dot_config/wireplumber/wireplumber.conf.d/` | стабильное имя USB-мика, BT только A2DP |
| `dot_config/systemd/user/mic-gain.service` | возврат гейна встроенного ALC270 после старта PipeWire |
| `dot_config/systemd/user/pipewire.service.wants/` | автозапуск `mic-gain` вместе с PipeWire |

Важно: путь `~/.config/pipewire.conf.d/` PipeWire **не читает** — нужен
именно `~/.config/pipewire/pipewire.conf.d/`. Старый файл по неверному пути
можно удалить: `rm -rf ~/.config/pipewire.conf.d`.

Для USB-шины нужен `librnnoise_ladspa`; для `mic-gain` — `alsa-utils`.

### 4. User-сервисы

`dot_config/systemd/user/` содержит только самописное:

- `edgepad.service` + `~/.local/bin/edgepad-session` (сам бинарь ставит
  `~/dev/me/edgepad/install.sh`);
- `mic-gain.service`;
- `hyprland-session.target`.

```sh
systemctl --user daemon-reload
systemctl --user enable --now edgepad.service
```

Остальные user-юниты (DMS, mihomo, sunshine и т.п.) ставятся своими
пакетами/инсталляторами и здесь не дублируются.

### 5. Приоритеты (ananicy) — один скрипт

```sh
./setup-ananicy.sh
```

Ставит `ananicy-cpp`, сносит `cachyos-ananicy-rules`, раскладывает файлы
`~/.config/ananicy/*` из репозитория, подключает симлинги в `/etc/ananicy.d`,
ставит drop-in `ProtectHome=read-only`, перезапускает демона и проверяет
правила на свежих процессах. Идемпотентен — повторный запуск это перепроверка.

## .chezmoiignore: что `chezmoi apply` НЕ трогает

- `README.md`, `setup-ananicy.sh` — документация и скрипт, не dotfiles;
- `etc` — системные файлы (применяются через `rsync`);
- `graphify-out` — локальная база graphify, пересобирается хуком.

## Что где лежит

| Путь | Что |
|---|---|
| `dot_config/hypr/` | Hyprland на Lua: конфиг, бинды, анимации, плагины |
| `dot_config/niri/` | niri на KDL |
| `dot_config/pipewire/`, `dot_config/wireplumber/` | звук |
| `dot_config/systemd/user/` | самописные user-юниты |
| `dot_config/environment.d/` | `LIBVA_*`, `MOZ_ENABLE_WAYLAND` |
| `dot_config/fastfetch/` | приветствие |
| `dot_config/ananicy/` | исходники правил приоритетов |
| `dot_config/edgepad/` | конфиг edgepad |
| `dot_ssh/config` | хосты (ключи не версионируются) |
| `dot_local/bin/executable_edgepad-session` | выбор конфига edgepad по сессии |
| `etc/` | системные файлы, применяются отдельно |

### Что генерируется и намеренно не версионируется

- темы DCH/DMS: `dot_config/hypr/dch.lua`, `hypr/dms/`, `hypr/capsule/`,
  `fish/colors.fish`, `fastfetch/themes/*`, темы терминалов;
- состояние Hyprland: `.anim_state`, `.blur_state`, `animations/active.lua`;
- `dot_config/fish/fish_variables` — машинные PATH и universal-переменные;
- `graphify-out/`.

После установки тем их нужно один раз применить через DCH/DMS.

`dot_config/hypr/plugins/mousetrap` тоже не дублируется: живой плагин —
симлинк на `~/dev/me/mousetrap`.

## Правило правок

Правишь в **репозитории** (`~/dev/me/dots/dot_config/...`), потом
`chezmoi apply`. Если наоборот — правил в `~/.config`, забирай обратно:

```sh
chezmoi re-add
git diff
```

`chezmoi status` покажет расхождения: `MM` — менялось и там, и там,
`DA` — файл есть в репозитории, но удалён из дома (кандидат на удаление).

## Правила ananicy: что с чем

- `greetd` → nice **0**, BE4. Стоковое правило CachyOS давало `Launcher`
  (nice 16 + idle) и **наследовалось всей сессией** — отсюда вялый курсор.
- `edgepad`, `noctalia`, `Xwayland`, `keyd`, `pipewire*`, `wireplumber` → **−12**.
- `node` (vicinae/noctalia UI) → **−4**, а не 16 + SCHED_IDLE.
- `cargo`, `rustc`, `cc1`, `make`, `ninja`… → **10**: сборки уступают десктопу.
- `NetworkManager`, `bluetoothd` → **10**, а не 16 + idle.

Проверка после правки: `./setup-ananicy.sh` гоняет пробы (greetd→0, cargo→10,
foot→−4, pipewire→−12) на свежих процессах.

`pacman -Dk` после удаления `cachyos-ananicy-rules` жалуется на зависимость
`cachyos-settings` — нормально, сам пакет на правила не ссылается.
