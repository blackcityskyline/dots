# source /usr/share/cachyos-fish-config/cachyos-config.fish
source ~/.config/fish/functions/navigation.fish
source ~/.config/fish/functions/swap-names.fish
# source ~/.config/fish/conf.d/tokyonight_night.fish
# starship init fish | source
zoxide init fish | source
thefuck --alias | source
export QT_QPA_PLATFORMTHEME=qt6ct

## Functions

# Greeting
set -g fish_greeting ""
greeting

# Set nvim as sudoedit
set -gx SUDO_EDITOR nvim

# Reef bash full compatibility
# if type -q reef
#     reef persist full >/dev/null 2>&1
# end

## Useful aliases

# Replace ls with eza
alias lss='eza -al --color=always --group-directories-first --icons' # preferred listing
alias la='eza -a --color=always --group-directories-first --icons' # all files and dirs
alias ll='eza -l --color=always --group-directories-first --icons' # long format
alias lt='eza -aT --color=always --group-directories-first --icons' # tree listing
alias l.="eza -a | grep -e '^\.'" # show only dotfiles
alias ls='eza -aG --color=always --icons=always'

# Common use
alias grubup="sudo grub-mkconfig -o /boot/grub/grub.cfg"
alias fixpacman="sudo rm /var/lib/pacman/db.lck"
alias tarnow='tar -acf '
alias untar='tar -zxvf '
alias wget='wget -c '
alias psmem='ps auxf | sort -nr -k 4'
alias psmem10='ps auxf | sort -nr -k 4 | head -10'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'
alias cdd='z'
alias dir='dir --color=auto'
alias vdir='vdir --color=auto'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias hw='hwinfo --short' # Hardware Info
alias big="expac -H M '%m\t%n' | sort -h | nl" # Sort installed packages according to size in MB
alias gitpkg='pacman -Q | grep -i "\-git" | wc -l' # List amount of -git packages

# Get fastest mirrors
alias rmirrors='sudo cachyos-rate-mirrors --save /etc/pacman.d/mirrorlist arch && sudo cachyos-rate-mirrors --save /etc/pacman.d/cachyos-mirrorlist cachyos'

# Help people new to Arch
alias tb='nc termbin.com 9999'

# Get the error messages "

# Power & Sessionss
alias reboot='sudo reboot now'
alias terminate='loginctl terminate-user $(whoami)'
alias shutdown='sudo shutdown now'
alias session='lock-sessions'
alias user-status='loginctl user-status'
alias list-users='loginctl list-users'

# Terminal, Files, Apps, Manage
alias em='emacs doom -nw'
alias se='sudoedit'
alias vcat='vimcat'
alias cat='bat'
alias cls='clear'
alias clsls='clear && ls'
alias clslsl='clear && ls'
alias h='history'
alias ex='exit'
alias pls='sudo'
alias s='sudo'
alias ff='fastfetch'
alias ff1='$HOME/bin/fetchs/fetch1'
alias pubip='curl ifconfig.me && echo ""'
alias lasterrors='journalctl -b -p err'
alias reload='source $HOME/.config/fish/config.fish'
alias d='dstl'
alias feh="feh --scale-down"
alias systemd-manager="systemd-manager-tui"
alias chtm='chatterm'
alias do='disown'
alias mount-samba="sudo mount -t cifs -o uid=1000,gid=1000 //192.168.0.101/files /mnt/files"
alias feh='feh --geometry 800x600 --auto-zoom --scale-down "$argv"'

## File & Directory
alias sl='ls'
alias mv='mv -i -nv'
alias cp='cp -i -rnv'
alias rm='rm -i'
alias toclip='xclip -i -selection clipboard'
alias fromclip='xclip -o -selection clipboard'
alias da='du -sch' # check current directory size
alias lad='ls -d .*/' # list directories starting with dot only	
alias lsa='ls -d .*' # list hidden directories & files starting with dot
alias lsbig='ls -lS --group-directories-first | head -n 11' # listk biggest directories and show top10
alias lsd='ls -d */' # list directories only 
alias ut='tar xf' # tar

# Pacman
alias pacupgn='sudo pacman -Syu --noconfirm'
alias pacupg='sudo pacman -Syu'
alias pacin='sudo pacman -Sy'
alias paclean='sudo pacman -Sc'
alias pacins='sudo pacman -U'
alias paclr='sudo pacman -Scc'
alias pacre='sudo pacman -R'
alias pacrem='sudo pacman -Rns'
alias pacremc='sudo pacman -Rncs'
alias pacrep='pacman -Si'
alias pacreps='pacman -Ss'
alias pacloc='pacman -Qi'
alias paclocs='pacman -Qs'
alias pacinsd='sudo pacman -S --asdeps'
alias pacmir='sudo pacman -Syy'
alias paclsorphans='sudo pacman -Qdt'
alias pacrmorphans='sudo pacman -Rs $(pacman -Qtdq)'
alias pacfileupg='sudo pacman -Fy'
alias pacfiles='pacman -F'
alias pacls='pacman -Ql'
alias pacown='pacman -Qo'
alias pacupd='sudo pacman -Sy'

# AUR Helpers
alias yaconf='yay -Pg'
alias yaclean='yay -Sc'
alias yaclr='yay -Scc'
alias yaupg='yay -Syu'
alias yasu='yay -Syu --noconfirm'
alias yain='yay -Sy'
alias yains='yay -U'
alias yare='yay -R'
alias yarem='yay -Rns'
alias yarep='yay -Si'
alias yareps='yay -Ss'
alias yaloc='yay -Qi'
alias yalocs='yay -Qs'
alias yalst='yay -Qe'
alias yaorph='yay -Qtd'
alias yainsd='yay -S --asdeps'
alias yamir='yay -Syy'
alias yaupd='yay -Sy'
alias parin='paru -Sy'
alias parupg='paru -Syu'
alias pupg='paru -Syu --noconfirm --combinedupgrade'
alias pms='pacseek'

# Pacman others
alias pkglist='pacman -Qs --color=always | less -R'
alias pacman-fzf-local="pacman -Qq | fzf --preview 'pacman -Qil {}' --layout=reverse --bind 'enter:execute(pacman -Qil {} | less)'"
alias pacman-fzf-remote="pacman -Slq | fzf --preview 'pacman -Si {}' --layout=reverse"
alias paclocss='pacman -Qs --color=always | less -R'
alias pacloc='pacman -Qi | grep -E "Название | Описание" | less'
alias forceupdate='sudo pacman -Syyu'
alias update='sudo pacman -Syu'
alias cleanup='sudo pacman -Rns (pacman -Qtdq)'

# Network 
alias ipv4="ip addr show | grep 'inet ' | grep -v '127.0.0.1' | cut -d' ' -f6 | cut -d/ -f1"
alias ping8='ping 8.8.8.8'
alias torsocks-test='torsocks curl 2ip.ru'
alias tor-test='curl --socks5-hostname 127.0.0.1:9050 https://2ip.ru'
alias ip='ip --color=auto'
alias pacman-proxy='http_proxy="http://127.0.0.1:12334" https_proxy="http://127.0.0.1:12334" pacman'
alias paru-proxy='http_proxy="http://127.0.0.1:12334" https_proxy="http://127.0.0.1:12334" paru'
alias yay-proxy='http_proxy="http://127.0.0.1:12334" https_proxy="http://127.0.0.1:12334" yay'
alias proxy='http_proxy="http://127.0.0.1:12334" https_proxy="http://127.0.0.1:12334" '
alias nmtui='$HOME/bin/others/nmtui'
alias bt='bluetui'
# System
alias sctl='sudo systemctl'
alias stop='sudo systemctl stop'
alias start='sudo systemctl start'
alias restart='sudo systemctl restart'
alias enable='sudo systemctl enable'
alias disable='sudo systemctl disable'
alias sstatus='sudo systemctl status'
alias dmesgg='dmesg --human --follow-new --decode --kernel'
alias lsblkk='lsblk -o NAME,FSTYPE,PARTLABEL,LABEL,MOUNTPOINT,TYPE,TRAN,SIZE,MODEL,VENDOR'
alias tlog='tail -f /var/log/syslog || journalctl'
alias drop-caches 'echo 3 | sudo tee /proc/sys/vm/drop_caches'
alias swapr 'sudo swapoff -a && sudo swapon -a'
## Display critical errors
alias syslog_emerg="sudo dmesg --level=emerg,alert,crit"
## Output common errors
alias syslog="sudo dmesg --level=err,warn"
## Print logs from x server
alias xlog='grep "(EE)\|(WW)\|error\|failed" ~/.local/share/xorg/Xorg.0.log'
## Remove archived journal files until the disk space they use falls below 100M
alias vacuum="journalctl --vacuum-size=100M"
## Make all journal files contain no data older than 2 weeks
alias vacuum_time="journalctl --vacuum-time=2weeks"
alias turbo0='sudo cpupower frequency-set -u 2000MHz'
alias turbo1='sudo cpupower frequency-set -u 2501MHz'

# Added by LM Studio CLI (lms)
set -gx PATH $PATH /home/black/.lmstudio/bin
# End of LM Studio CLI section

# Set vim as default system editor
set -Ux SYSTEMD_EDITOR nvim # или vim
