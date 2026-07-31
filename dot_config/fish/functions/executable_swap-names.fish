function sw --description 'Swap two filenames'
    if test (count $argv) -ne 2
        echo "❌ Usage: sw file1 file2"
        return 1
    end

    set file1 $argv[1]
    set file2 $argv[2]

    if not test -e "$file1"
        echo "❌ File '$file1' does not exist"
        return 1
    end
    if not test -e "$file2"
        echo "❌ File '$file2' does not exist"
        return 1
    end

    set tmp (mktemp -u)
    mv "$file1" "$tmp"
    and mv "$file2" "$file1"
    and mv "$tmp" "$file2"

    if test $status -eq 0
        echo "✅ Files successfully swapped:"
        echo "   '$file1' <-> '$file2'"
    else
        echo "❌ Error swapping files"
        # Try to restore if temporary file is left
        if test -e "$tmp"
            mv "$tmp" "$file1" 2>/dev/null
        end
        return 1
    end
end
