# Function for fast kernel switching
function kernel-switch
    if test (count $argv) -eq 0
        echo "Usage: kernel-switch <kernel_name>"
        echo "Examples:"
        echo "  kernel-switch linux-cachyos"
        echo "  kernel-switch linux-lts"
        echo "  kernel-switch linux-zen"
        return 1
    end

    set -l kernel_name $argv[1]

    echo "Installing kernel $kernel_name..."

    # Check availability
    if not pacman -Si $kernel_name >/dev/null 2>&1
        echo "Error: kernel $kernel_name not found in repositories"
        echo "Check: pacman -Ss $kernel_name"
        return 1
    end

    # Install
    sudo pacman -S $kernel_name

    # Update configs
    echo "Updating initramfs..."
    sudo mkinitcpio -P

    echo "Updating GRUB..."
    sudo grub-mkconfig -o /boot/grub/grub.cfg

    echo "Done! Kernel $kernel_name installed."
    echo "Reboot and select it in GRUB menu to use."

    # Show comparison
    echo ""
    echo "Current kernel: "(uname -r)
    echo "Installed: $kernel_name"
end
