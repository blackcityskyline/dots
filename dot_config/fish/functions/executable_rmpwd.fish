# Remove current directory
function rmpwd
    set current_dir (pwd)
    read -P "Delete '$current_dir'? (y/n): " answer
    if test "$answer" = y -o "$answer" = Y
        cd ..
        rm -rf "$current_dir"
        echo "Deleted '$current_dir'."
    else
        echo "Aborted."
    end
end
