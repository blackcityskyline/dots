#!/bin/sh
# Настраивает ananicy-cpp с нашими правилами после чистой установки системы.
# Идемпотентен — можно гонять сколько угодно, он только проверит и починит.
#
#   ./setup-ananicy.sh
#   SUDO_PASSWORD=... ./setup-ananicy.sh   # для безTTY-запуска
#
# Что делает:
#   1. ставит ananicy-cpp (extra), если его нет;
#   2. удаляет cachyos-ananicy-rules — 15 800 чужих правил, включая баг
#      greetd -> nice 16 + idle, который наследуется ВСЕЙ сессией;
#   3. подключает ~/.config/ananicy/* симлингами на этот репозиторий
#      (правила правятся тут, в git, а не в живой системе);
#   4. раскладывает симлинги в /etc/ananicy.d и drop-in
#      ProtectHome=read-only (без него демон не видит /home и правила
#      из хомяка молча не применяются);
#   5. перезапускает демона и проверяет правила на свежих процессах.
#
# Примечание: после удаления cachyos-ananicy-rules `pacman -Dk` будет
# жаловаться на зависимость cachyos-settings — это нормально, сам пакет
# на правила не ссылается.

set -eu

REPO_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SRC="$REPO_DIR/dot_config/ananicy"
HOME_CFG="${XDG_CONFIG_HOME:-$HOME/.config}/ananicy"
RULES="types.types desktop.rules build.rules greetd.rules edgepad.rules"

info() { printf '  %s\n' "$*"; }
die()  { printf 'ошибка: %s\n' "$*" >&2; exit 1; }

[ "$(id -u)" -ne 0 ] || die "запусти от своего пользователя, не от root"

# sudo: обычный интерактивный запрос пароля либо SUDO_PASSWORD из окружения
run() {
    if [ -n "${SUDO_PASSWORD:-}" ]; then
        printf '%s\n' "$SUDO_PASSWORD" | sudo -S "$@"
    else
        sudo "$@"
    fi
}

# ---- 1. пакеты ----------------------------------------------------------
if ! pacman -Q ananicy-cpp >/dev/null 2>&1; then
    info "ставлю ananicy-cpp"
    run pacman -S --needed --noconfirm ananicy-cpp
else
    info "ananicy-cpp уже установлен"
fi

if pacman -Q cachyos-ananicy-rules >/dev/null 2>&1; then
    info "удаляю cachyos-ananicy-rules (15 800 чужих правил)"
    run pacman -Rdd --noconfirm cachyos-ananicy-rules
else
    info "cachyos-ananicy-rules не установлен"
fi

# ---- 2. хомяк: симлинги на репозиторий -----------------------------------
mkdir -p "$HOME_CFG/rules"
for name in $RULES; do
    link="$HOME_CFG/rules/$name"
    src="$SRC/rules/$name"
    [ -f "$src" ] || die "нет исходника $src"
    if [ -L "$link" ] && [ "$(readlink "$link")" = "$src" ]; then
        continue
    fi
    if [ -e "$link" ] && [ ! -L "$link" ]; then
        cp -a "$link" "$link.bak"
        info "старый $link -> $link.bak"
    fi
    ln -sfn "$src" "$link"
    info "хомяк: rules/$name -> репозиторий"
done

link="$HOME_CFG/ananicy.conf"; src="$SRC/ananicy.conf"
if [ -L "$link" ] && [ "$(readlink "$link")" = "$src" ]; then
    :
else
    if [ -e "$link" ] && [ ! -L "$link" ]; then
        cp -a "$link" "$link.bak"
        info "старый $link -> $link.bak"
    fi
    ln -sfn "$src" "$link"
    info "хомяк: ananicy.conf -> репозиторий"
fi

# ---- 3. /etc: симлинги ---------------------------------------------------
run mkdir -p /etc/ananicy.d/01-custom
run ln -sfn "$HOME_CFG/rules/types.types" /etc/ananicy.d/00-types.types
run ln -sfn "$HOME_CFG/ananicy.conf" /etc/ananicy.d/ananicy.conf
for name in desktop.rules build.rules greetd.rules edgepad.rules; do
    run ln -sfn "$HOME_CFG/rules/$name" /etc/ananicy.d/01-custom/$name
done
info "/etc/ananicy.d: симлинги обновлены"

# ---- 4. drop-in ProtectHome ---------------------------------------------
DROPIN_SRC="$REPO_DIR/etc/systemd/system/ananicy-cpp.service.d/home-rules.conf"
if [ -f "$DROPIN_SRC" ]; then
    run mkdir -p /etc/systemd/system/ananicy-cpp.service.d
    run cp "$DROPIN_SRC" /etc/systemd/system/ananicy-cpp.service.d/home-rules.conf
    info "drop-in ProtectHome=read-only установлен"
fi

# ---- 5. рестарт ----------------------------------------------------------
run systemctl daemon-reload
run systemctl enable --now ananicy-cpp >/dev/null 2>&1 || true
run systemctl restart ananicy-cpp
sleep 3

run journalctl -u ananicy-cpp -b -n 100 --no-pager 2>/dev/null \
    | grep -E "Worker initialized|Config check_freq" | tail -2 | sed 's/^/  /' || true

loaded=$(ananicy-cpp dump rules 2>/dev/null | grep -cE '^    "[^"]+": \{' || true)
info "правил в дампе: ${loaded:-0}"

# ---- 6. пробы на свежих процессах ---------------------------------------
# Пробы идут из ~/.local/tbin, а не из /tmp: PrivateTmp=yes прячет /tmp от
# демона, и исполняемые файлы там правил не получают.
T="$HOME/.local/tbin"
mkdir -p "$T"
probe() {
    name=$1 want=$2
    cp /usr/bin/sleep "$T/$name"
    "$T/$name" 15 & pid=$!
    sleep 4
    got=$(awk '{print $19}' "/proc/$pid/stat" 2>/dev/null || echo "?")
    kill "$pid" 2>/dev/null || true
    wait "$pid" 2>/dev/null || true
    rm -f "$T/$name"
    if [ "$got" = "$want" ]; then
        info "проба $name: nice $got OK"
    else
        die "проба $name: nice $got, ожидалось $want"
    fi
}
probe greetd 0
probe cargo 10
probe foot -4
probe pipewire -12

info "готово. Правила правятся в $SRC, потом: sudo systemctl restart ananicy-cpp"
