function kernel-info --description "Universal kernel info for Arch-based systems"
    set -l bold (set_color -o)
    set -l reset (set_color normal)
    set -l green (set_color green)
    set -l yellow (set_color yellow)
    set -l red (set_color red)
    set -l blue (set_color blue)
    set -l magenta (set_color magenta)
    set -l cyan (set_color cyan)

    # Detect distribution
    set -l distro_name "Unknown"
    set -l distro_family "unknown"
    if test -f /etc/os-release
        set distro_name (grep '^NAME=' /etc/os-release | cut -d= -f2 | string trim -c '"')
    end

    # Detect supported kernel types
    set -l supports_cachyos false
    set -l supports_aur false
    set distro_family (echo $distro_name | string lower)
    if string match -q "*cachyos*" $distro_family
        set supports_cachyos true
        set supports_aur true
    else if string match -q "*arch*" $distro_family; or string match -q "*manjaro*" $distro_family; or string match -q "*endeavouros*" $distro_family; or string match -q "*arcolinux*" $distro_family
        set supports_aur true
    end

    # Header based on distribution
    set -l header_color $cyan
    if string match -q "*cachyos*" $distro_family
        set header_color $magenta
        echo $magenta"CACHYOS KERNEL ANALYSIS"$reset
    else if string match -q "*manjaro*" $distro_family
        set header_color $green
        echo $green"MANJARO KERNEL ANALYSIS"$reset
    else if string match -q "*endeavouros*" $distro_family
        set header_color $blue
        echo $blue"ENDEAVOUROS KERNEL ANALYSIS"$reset
    else if string match -q "*arcolinux*" $distro_family
        set header_color $cyan
        echo $cyan"ARCOLINUX KERNEL ANALYSIS"$reset
    else if string match -q "*arch*" $distro_family
        set header_color $cyan
        echo $cyan"ARCH-BASED KERNEL ANALYSIS"$reset
    end

    echo ""
    echo "Distribution: $distro_name"
    echo ""

    # 1. Current kernel
    echo $yellow"1. Current running kernel:"$reset
    set -l current (uname -r)
    echo "   Version: $current"

    # Determine kernel type (universal)
    set -l kernel_type "standard"
    if string match -q "*cachyos*" $current; or string match -q "*bmq*" $current; or string match -q "*zen*" $current; or string match -q "*hardened*" $current
        set kernel_type "custom"
    end

    if test $kernel_type = "custom"
        echo "   "$green"Type: Custom kernel"$reset
    else
        echo "   "$blue"Type: Standard kernel"$reset
    end

    # 2. Installed kernels (universal search)
    echo $yellow"2. Installed kernels:"$reset

    # Get ALL kernels from pacman
    set -l all_kernels (pacman -Q | grep '^linux' | grep -v 'headers\|firmware\|docs\|tools')

    if test (count $all_kernels) -eq 0
        echo "   "$red"No installed kernels found!"$reset
        echo "   "$blue"Try: "$reset"pacman -Q | grep linux"
    else
        # Group by type
        set -l cachyos_kernels
        set -l official_kernels
        set -l aur_kernels
        set -l other_kernels

        for kernel in $all_kernels
            set -l name (echo $kernel | awk '{print $1}')
            set -l ver (echo $kernel | awk '{print $2}')
            if string match -q "*cachyos*" $name; or string match -q "*bmq*" $name; or string match -q "*zen*" $name; or string match -q "*hardened*" $name
                set cachyos_kernels $cachyos_kernels "$name $ver"
            else if string match -q "*arch*" $name
                set official_kernels $official_kernels "$name $ver"
            else if string match -q "*ck*" $name; or string match -q "*lts*" $name; or string match -q "*zen*" $name; or string match -q "*rt*" $name; or string match -q "*xanmod*" $name
                set aur_kernels $aur_kernels "$name $ver"
            else
                set other_kernels $other_kernels "$name $ver"
            end
        end

        # Output by groups
        if test (count $cachyos_kernels) -gt 0
            echo "   "$magenta"CachyOS kernels:"$reset
            for kernel in $cachyos_kernels
                set -l name (echo $kernel | awk '{print $1}')
                set -l ver (echo $kernel | awk '{print $2}')
                if string match -q "*$current*" $kernel
                    echo "   • "$green$name $ver$reset" "$cyan"<-- CURRENT"$reset
                else
                    echo "   • "$green$name $ver$reset
                end
            end
            echo ""
        end

        if test (count $official_kernels) -gt 0
            echo "   "$cyan"Official Arch kernels:"$reset
            for kernel in $official_kernels
                set -l name (echo $kernel | awk '{print $1}')
                set -l ver (echo $kernel | awk '{print $2}')
                if string match -q "*$current*" $kernel
                    echo "   • "$green$name $ver$reset" "$cyan"<-- CURRENT"$reset
                else
                    echo "   • "$green$name $ver$reset
                end
            end
            echo ""
        end

        if test (count $aur_kernels) -gt 0
            echo "   "$yellow"AUR kernels:"$reset
            for kernel in $aur_kernels
                set -l name (echo $kernel | awk '{print $1}')
                set -l ver (echo $kernel | awk '{print $2}')
                if string match -q "*$current*" $kernel
                    echo "   • "$green$name $ver$reset" "$cyan"<-- CURRENT"$reset
                else
                    echo "   • "$green$name $ver$reset
                end
            end
            echo ""
        end

        if test (count $other_kernels) -gt 0
            echo "   "$blue"Other kernels:"$reset
            for kernel in $other_kernels
                set -l name (echo $kernel | awk '{print $1}')
                set -l ver (echo $kernel | awk '{print $2}')
                if string match -q "*$current*" $kernel
                    echo "   • "$green$name $ver$reset" "$cyan"<-- CURRENT"$reset
                else
                    echo "   • "$green$name $ver$reset
                end
            end
        end
    end

    # 3. Files in /boot (universal search)
    echo $yellow"3. Kernel files in /boot:"$reset

    # Search kernel files various ways
    set -l boot_files

    # Primary paths
    for path in /boot/vmlinuz-* /boot/initramfs-*.img /boot/EFI/Linux/*.efi
        for f in $path
            if test -f $f
                set boot_files $boot_files $f
            end
        end
    end

    # General pattern search
    if test (count $boot_files) -eq 0
        for f in (find /boot -type f \( -name "*vmlinuz*" -o -name "*initramfs*" -o -name "*.efi" \) 2>/dev/null)
            set boot_files $boot_files $f
        end
    end

    # If nothing found, try ls
    if test (count $boot_files) -eq 0
        set boot_files (ls /boot/* 2>/dev/null)
    end

    # Deduplicate and sort
    set -l unique_files
    for f in $boot_files
        if not contains $f $unique_files
            set unique_files $unique_files $f
        end
    end
    set boot_files $unique_files

    if test (count $boot_files) -gt 0
        for f in $boot_files
            set -l fname (basename $f)
            set -l fsize (stat -c %s $f 2>/dev/null || echo 0)
            set fhuman (numfmt --to=iec --suffix=B $fsize 2>/dev/null || echo "$fsize bytes")
            # Color by type
            set -l fcolor $white
            if string match -q "*vmlinuz*" $fname
                set fcolor $green
            else if string match -q "*initramfs*" $fname
                set fcolor $cyan
            else if string match -q "*.efi" $fname
                set fcolor $yellow
            end
            if string match -q "*$current*" $fname
                echo "   • "$fcolor$fname$reset" ("$fhuman") "$green"<-- CURRENT"$reset
            else
                echo "   • "$fcolor$fname$reset" ("$fhuman")"
            end
        end
    else
        echo "   "$yellow"No kernel files found in standard locations"$reset
        echo "   "$blue"Full system search: "$reset"(find / -name \"*vmlinuz*\" 2>/dev/null | wc -l) files"
    end

    # 4. Available in repositories (smart search)
    echo $yellow"4. Available kernels in repositories:"$reset

    # Check available repos
    set -l has_aur_helper (command -v yay || command -v paru || command -v pamac || echo "")

    # Arch repos
    if test -f /etc/pacman.d/mirrorlist; or test -f /etc/pacman.conf
        echo "   "$cyan"Official Arch repositories:"$reset
        for kname in linux linux-lts linux-zen linux-hardened
            set kinstalled ""
            if pacman -Q $kname >/dev/null 2>&1
                set kinstalled "$cyan[installed]"$reset
            end
            echo "   • "$green$kname $kinstalled$reset
        end
    else
        echo "   "$yellow"Could not get kernel list"$reset
    end

    # CachyOS repos
    if test "$supports_cachyos" = "true"
        echo "   "$magenta"CachyOS repositories:"$reset
        for kname in linux-cachyos linux-cachyos-lts linux-cachyos-zen linux-cachyos-bmq
            set kinstalled ""
            if pacman -Q $kname >/dev/null 2>&1
                set kinstalled "$cyan[installed]"$reset
            end
            echo "   • "$green$kname $kinstalled$reset
        end
    end

    # AUR
    if test "$supports_aur" = "true"
        echo "   "$yellow"Chaotic-AUR (AUR kernels):"$reset
        echo "   • linux-xanmod (custom build)"
        echo "   • linux-ck (Con Kolivas patches)"
        echo "   • linux-tkg (gaming optimizations)"
        echo "   • linux-rt (real-time)"

        if test -n "$has_aur_helper"
            echo "   "$yellow"AUR kernels (via $has_aur_helper):"$reset
            echo "   • linux-xanmod (custom build)"
            echo "   • linux-ck (Con Kolivas patches)"
            echo "   • linux-tkg (gaming optimizations)"
            echo "   • linux-rt (real-time)"
        end
    end

    # 5. System information
    echo $yellow"5. System information:"$reset
    echo "   • Architecture: "(uname -m)
    set -l bootloader (command -v grub-install >/dev/null && echo "GRUB" || \
                        command -v bootctl >/dev/null && echo "systemd-boot" || \
                        command -v rEFInd-install >/dev/null && echo "rEFInd" || \
                        echo "unknown")
    echo "   • Bootloader: $bootloader"

    if test "$bootloader" = "GRUB"
        set grub_version (pacman -Q grub 2>/dev/null | awk '{print $2}' || echo "unknown")
        echo "   • GRUB version: $grub_version"
    end

    echo "   • System type: "(test -d /sys/firmware/efi && echo "UEFI" || echo "BIOS/Legacy")
    echo "   • Loaded modules: "(lsmod | wc -l)

    # Kernel parameters
    if test -f /proc/cmdline
        echo "   • Kernel parameters: "(string sub -l 60 (cat /proc/cmdline))"..."
        set -l cmdline (cat /proc/cmdline)
        # Useful parameters
        if string match -q "*rootflags=subvol*" $cmdline
            set subvol (echo $cmdline | grep -oP 'subvol=\K[^ ]+' || echo "unknown")
            echo "   • Filesystem: BTRFS $subvol"
        end
        set root_dev (echo $cmdline | grep -oP 'root=\K[^ ]+' || echo "unknown")
        echo "   • Root partition: $root_dev"
    end

    # 6. System status
    echo $green" SYSTEM STATUS:"$reset
    echo "   • Uptime: "(uptime -p | cut -d' ' -f2- || echo "unknown")

    # Memory
    if test -f /proc/meminfo
        set mem_info (cat /proc/meminfo)
        echo "   • Memory: "(echo $mem_info | awk '/MemTotal/{total=$2}/MemAvailable/{avail=$2}END{print avail "/" total " (" int(avail*100/total) "% free)"}')
    end

    # Disk
    if command -v df >/dev/null
        set disk_info (df -h / | tail -1)
        echo "   • Disk (/): "(echo $disk_info | awk '{print $3 "/" $2 " (" $5 ")"}')
    end

    # 7. Recommendations for specific system
    echo $magenta" RECOMMENDATIONS:"$reset

    if string match -q "*cachyos*lts*" $current
        echo "   Using CachyOS LTS (stable)."
        echo "   To test a new kernel: "$magenta"sudo pacman -S linux-cachyos"$reset
    else if string match -q "*cachyos*" $current
        echo "   Using CachyOS main (latest)."
        echo "   For stability: "$magenta"sudo pacman -S linux-cachyos-lts"$reset
    else if string match -q "*manjaro*" $distro_family
        echo "   Manjaro uses its own kernels."
        echo "   Update: "$green"sudo pacman -Syu"$reset
        echo "   Install LTS: "$green"sudo pacman -S linux-lts"$reset
    else if string match -q "*arch*" $distro_family
        if test "$supports_cachyos" = "true"
            echo "   Using CachyOS kernel."
            echo "   Update: "$magenta"sudo pacman -Syu"$reset
        else
            echo "   Try CachyOS kernels: "$magenta"sudo pacman -S linux-cachyos"$reset
        end
        if string match -q "*zen*" $current; or string match -q "*lts*" $current
            echo "   Using Arch kernel."
            echo "   Update: "$cyan"sudo pacman -Syu"$reset
        else
            echo "   Try CachyOS: "$magenta"sudo pacman -S linux-cachyos"$reset
        end
    end

    echo $blue" GENERAL COMMANDS:"$reset
    echo "   • Update all: sudo pacman -Syu"
    echo "   • Update GRUB: sudo grub-mkconfig -o /boot/grub/grub.cfg"
    echo "   • Rebuild initramfs: sudo mkinitcpio -P"
    echo "   • Show GRUB menu: reboot, press Esc/Shift"

    # Script version info
    echo $yellow" Universal script for Arch-based systems"$reset
    echo "   Supports: Arch, CachyOS, Manjaro, EndeavourOS, ArcoLinux and others"
end
