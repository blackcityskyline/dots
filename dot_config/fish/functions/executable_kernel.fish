function kernel
    set current (uname -r)

    if string match -q "*cachyos*" $current
        echo "CACHYOS KERNEL"
        echo "=============="
    else
        echo "ARCH LINUX KERNEL"
        echo "================"
    end

    echo ""
    echo "Current: "(set_color green)$current(set_color normal)
    echo ""

    echo "Installed:"
    pacman -Q | grep '^linux' | grep -v 'headers\|firmware' | while read pkg
        if string match -q "*$current*" $pkg
            echo "  > "$(set_color cyan)$pkg$(set_color normal)
        else
            echo "    $pkg"
        end
    end

    echo ""
    echo "Files in /boot:"
    ls -lh /boot/vmlinuz-* 2>/dev/null || echo "  (none)"

    echo ""
    echo "Tips:"
    echo "  sudo pacman -S linux-cachyos     # CachyOS"
    echo "  sudo pacman -S linux-cachyos-lts # CachyOS LTS"
    echo "  sudo pacman -S linux-lts         # Arch LTS"
    echo "  sudo grub-mkconfig -o /boot/grub/grub.cfg"
end
