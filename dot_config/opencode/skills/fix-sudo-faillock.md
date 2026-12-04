---
name: Fix sudo faillock
description: sudo отвергает ПРАВИЛЬНЫЙ пароль ("Sorry, try again" с первой попытки) после блокировки pam_faillock. Use when sudo/su/login rejects a correct password after 3+ failed attempts - diagnose the tally, reset faillock, verify sudo works again.
---

# Fix sudo после блокировки pam_faillock

**Симптом:** `sudo` отвечает `Sorry, try again` сразу с первой попытки, хотя пароль точно верный.
**Причина:** `pam_faillock.so` в `/etc/pam.d/system-auth` заблокировал аккаунт после `deny` неудачных вводов (по умолчанию 3). Модуль `preauth` валит авторизацию ещё до `pam_unix`, поэтому верный пароль не принимается. Счётчик НЕ сбрасывается сам — нужен `authsucc`, то есть успешный вход, что и невозможно.

Типичная причина при работе агента: пароль и heredoc на одном stdin.

```sh
# ТАК НЕЛЬЗЯ — heredoc перехватывает stdin, sudo читает содержимое heredoc как пароль
printf 'password' | sudo -S sh -c 'cmd' <<'EOF'
...блок текста...
EOF
```

`sudo` прочитает первые 3 строки heredoc как попытки пароля → 3 ошибки → lockout.

## Диагностика

```sh
faillock              # свой tally, без root
faillock --user <name>  # чужой, нужен root
```

Записи с `V` в колонке Valid учитываются. `Type SVC` = PAM-сервис (`sudo`, `su`, `login`).

Хранилище на Arch: `/run/faillock/<user>`.

## Снятие блокировки

`pam_faillock` подключён только там, где сервис включает `system-auth`. На типовом Arch `/etc/pam.d/su` использует лишь `pam_rootok`/`pam_unix` — **`su` залочен не бывает**, поэтому обходить блокировку через него:

```sh
su -c 'faillock --user <name> --reset'
```

Полная очистка записей:

```sh
su -c 'faillock --user <name> --delete'
```

Нужен **root-пароль** (пароль пользователя из `wheel` не подойдёт). Запускать на настоящем TTY, из-под заблокированного `sudo` не выйдет.

Если и `su` залочен (в конфиг добавили `pam_faillock` и в `su`):

1. Вход на TTY под root.
2. Перезагрузка: `/run` — tmpfs, tally стирается при старте.
3. Очистить файл руками от root: `rm -f /run/faillock/<name>` (или `--dir`, если задан другой путь).
4. Если выставлен `unlock_time` в `/etc/security/faillock.conf` — дождаться истечения.

`/etc/security/faillock.conf` может отсутствовать — тогда действуют значения по умолчанию (`deny=3`, `unlock_time=0`, т.е. «навечно» до сброса).

## Проверка

```sh
sudo -k
printf 'admin\n' | sudo -S -v && echo "SUDO OK"
faillock   # записей с V быть не должно
```

## Профилактика

- Никогда не смешивать пайп с паролем и heredoc на одном stdin.
- Для записи текста в системный файл от root: сначала сохранить во временный файл обычным `write`/`tee`, потом отдельно
  `printf '<pass>\n' | sudo -S sh -c 'cat /tmp/x >> /target'` — в `sh -c` stdin не читается.
- Альтернатива без риска: `sudo -S` с паролем на отдельном fd
  (`sudo -S 3<<<'<pass>' < cmd` / `sudo --stdin < /dev/null`).
- После каждой подобной ошибки сразу снимать lockout, иначе все последующие вызовы `sudo` будут выглядеть как «пароль вдруг перестал работать».
