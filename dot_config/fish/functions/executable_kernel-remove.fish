# Function to remove kernels
function kernel-remove
    set -l current (uname -r)

    echo "Kernel removal"
    echo "==============="
    echo "Current kernel: "(set_color green)$current(set_color normal)
    echo ""

    # Show all kernels with numbers
    set -l kernels (pacman -Q | grep '^linux' | grep -v 'headers\|firmware\|docs\|tools')
    if test (count $kernels) -eq 0
        echo "No installed kernels found."
        return 1
    end

    echo "Select a kernel to remove:"
    set -l i 0
    for kernel in $kernels
        set i (math $i + 1)
        set -l name (echo $kernel | awk '{print $1}')
        # Mark active kernel
        if string match -q "*$current*" $name
            echo "  [$i] "$(set_color red)"$name <-- ACTIVE! DO NOT REMOVE!"$(set_color normal)
        else
            echo "  [$i] $name"
        end
    end
    echo "  [a] Remove all inactive"
    echo "  [q] Quit"
    echo ""

    read -l -P "Choice: " choice

    switch $choice
        case q
            echo "Exit."
            return
        case a
            echo "Removing all inactive kernels..."
            for kernel in $kernels
                set -l name (echo $kernel | awk '{print $1}')
                if not string match -q "*$current*" $name
                    echo "  Removing: $name"
                    sudo pacman -R $name
                end
            end
            echo "Done!"
            return
        case '*'
            if string match -q '^[0-9]+$' $choice; and test $choice -ge 1; and test $choice -le (count $kernels)
                set -l selected_kernel (echo $kernels[$choice] | awk '{print $1}')
                # Check it's not the active kernel
                if string match -q "*$current*" $selected_kernel
                    echo $(set_color red)"ERROR: This is the active kernel! Cannot remove!"$(set_color normal)
                    return 1
                end
                read -l -P "Remove $selected_kernel? (y/N): " confirm
                if test "$confirm" = y; or test "$confirm" = Y
                    echo "Removing $selected_kernel..."
                    sudo pacman -R $selected_kernel
                    echo "Done!"
                else
                    echo "Aborted."
                end
            else
                echo "Invalid choice."
            end
    end
end
