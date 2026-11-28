# ============================================
# navigation.fish - Full navigation for Fish Shell
# ============================================

# INIT FLAG
if not set -q __NAV_INITIALIZED
    set -g __NAV_INITIALIZED true

    # ============================================
    # CORE: ABBREVIATIONS FOR MOST COMMON COMMANDS
    # ============================================

    # BASIC NAVIGATION
    abbr .. 'cd ..'
    abbr ... 'cd ../..'
    abbr .... 'cd ../../..'
    abbr ..... 'cd ../../../..'

    # FILE LISTING
    abbr l 'eza -aG --icons'
    abbr la 'eza -a --group-directories-first --icons'
    abbr ll 'eza -lh --group-directories-first --icons'

    # COMMON DIRECTORIES
    abbr docs 'cd ~/Documents'
    abbr downloads 'cd ~/Downloads'
    abbr desktop 'cd ~/Desktop'
    abbr config 'cd ~/.config'
    abbr projects 'cd ~/projects'
    abbr etc 'cd /etc'
    abbr var 'cd /var'
    abbr tmp 'cd /tmp'
    abbr log 'cd /var/log'

    # ============================================
    # QUICK-LOAD FUNCTIONS (lightweight)
    # ============================================

    function mkcd
        mkdir -p $argv[1] && cd $argv[1]
    end

    function mkdirs
        for dir in $argv
            mkdir -p $dir
        end
    end

    # ============================================
    # LAZY LOADING SYSTEM
    # ============================================

    # List of all functions for lazy loading
    set -g __NAV_LAZY_FUNCTIONS \
        cpc cpcd mvc cpv \
        trash empty-trash show-trash restore \
        lsd lsf lt ldot lls llt lg \
        dus duh du-top info \
        bookmark bookmarks unbookmark \
        dirhistory d find-dir \
        findf findd findall ff \
        tarz tarbz untar unzip-all \
        mklink find-broken-links \
        backup restore-backup \
        pwd-info toggle-dir \
        find-project-root goto-type \
        nav-help

    # Create stubs for all functions
    for func in $__NAV_LAZY_FUNCTIONS
        function $func --inherit-variable func
            # Load full function on first call
            __nav_load_all_functions
            # Call the real function
            eval $func $argv
        end
    end

    # ============================================
    # FULL LOAD FUNCTION (everything else)
    # ============================================

    function __nav_load_all_functions
        # Remove self after first call
        functions -e __nav_load_all_functions
        functions -e __NAV_LAZY_FUNCTIONS

        # ============================================
        # BASIC NAVIGATION (full versions)
        # ============================================

        function ..
            cd ..
        end

        function ...
            cd ../..
        end

        function ....
            cd ../../..
        end

        function .....
            cd ../../../..
        end

        function mkcd
            if test (count $argv) -eq 0
                echo "Usage: mkcd <dirname>"
                return 1
            end
            mkdir -p $argv[1] && cd $argv[1]
        end

        function mkdirs
            for dir in $argv
                mkdir -p $dir
                echo "Created: $dir"
            end
        end

        # ============================================
        # COPY AND MOVE
        # ============================================

        function cpc
            if test (count $argv) -lt 2
                echo "Usage: cpc <source> <target>"
                return 1
            end
            cp -r $argv && cd (dirname $argv[-1])
        end

        function cpcd
            if test (count $argv) -lt 2
                echo "Usage: cpcd <file1> <file2> ... <target_dir>"
                return 1
            end
            cp -r $argv && cd $argv[-1]
        end

        function mvc
            if test (count $argv) -lt 2
                echo "Usage: mvc <source> <target>"
                return 1
            end
            mv $argv && cd (dirname $argv[-1])
        end

        function cpv
            if not command -q rsync
                echo "Install rsync: sudo pacman -S rsync"
                return 1
            end
            rsync -WavP --human-readable --progress $argv
        end

        # ============================================
        # DELETE AND TRASH
        # ============================================

        function trash
            mkdir -p ~/.trash
            if test (count $argv) -eq 0
                echo "Usage: trash <file1> <file2> ..."
                return 1
            end
            for file in $argv
                if test -e $file
                    mv $file ~/.trash/
                    echo "Moved to trash: $file"
                else
                    echo "File not found: $file"
                end
            end
        end

        function empty-trash
            if test -d ~/.trash
                echo "Clearing trash..."
                rm -rf ~/.trash/*
                echo "Trash cleared"
            else
                echo "Trash does not exist"
            end
        end

        function show-trash
            if test -d ~/.trash
                echo "Trash contents (~/.trash/):"
                eza -al --color=always --group-directories-first --icons ~/.trash/
            else
                echo "Trash does not exist"
            end
        end

        function restore
            if test (count $argv) -eq 0
                echo "Usage: restore <filename>"
                echo "Available files:"
                eza -a --color=always --group-directories-first --icons ~/.trash/ 2>/dev/null
                return 1
            end
            for file in $argv
                if test -e ~/.trash/$file
                    mv ~/.trash/$file .
                    echo "Restored: $file"
                else
                    echo "File not in trash: $file"
                end
            end
        end

        # ============================================
        # VIEW FILES AND DIRECTORIES
        # ============================================

        function l
            eza -aG --color=always --icons
        end

        function la
            eza -a --color=always --group-directories-first --icons
        end

        function ll
            eza -al --color=always --group-directories-first --icons
        end

        function lss
            eza -al --color=always --group-directories-first --icons
        end

        function lsd
            eza -D --color=always --group-directories-first --icons
        end

        function lsf
            eza -a --color=always --icons | grep -v '/$' | head -20
        end

        function lt
            eza -aT --color=always --group-directories-first --icons $argv
        end

        function ldot
            eza -a --color=always --icons | grep -e '^\.'
        end

        function lls
            eza -alS --color=always --group-directories-first --icons
        end

        function llt
            eza -alt --color=always --group-directories-first --icons
        end

        function lg
            eza -al --color=always --group-directories-first --icons --git $argv
        end

        # ============================================
        # SIZES AND INFO
        # ============================================

        function dus
            du -sh * | sort -h
        end

        function duh
            du -sh .
        end

        function du-top
            du -h --max-depth=1 | sort -hr | head -10
        end

        function info
            if test (count $argv) -eq 0
                echo "Usage: info <file>"
                return 1
            end
            for file in $argv
                echo "=== $file ==="
                if test -e $file
                    stat $file
                    echo "Type: "(file -b $file)
                    if test -f $file
                        echo "Size: "(du -h $file | cut -f1)
                        echo "Lines: "(wc -l < $file)
                        echo "EZA details:"
                        eza -l --color=always --icons $file
                    end
                else
                    echo "File does not exist"
                end
                echo ""
            end
        end

        # ============================================
        # QUICK DIRECTORY NAVIGATION (full versions)
        # ============================================

        function docs
            cd ~/Documents
        end
        function downloads
            cd ~/Downloads
        end
        function desktop
            cd ~/Desktop
        end
        function config
            cd ~/.config
        end
        function projects
            cd ~/projects
        end
        function etc
            cd /etc
        end
        function var
            cd /var
        end
        function tmp
            cd /tmp
        end
        function log
            cd /var/log
        end

        # ============================================
        # BOOKMARKS
        # ============================================

        function bookmark
            if test (count $argv) -eq 0
                echo "Usage: bookmark <name>"
                return 1
            end
            set bookmark_name $argv[1]
            set bookmark_file ~/.config/fish/bookmarks.fish
            if not test -f $bookmark_file
                touch $bookmark_file
            end
            echo "function $bookmark_name --description 'Bookmark: $bookmark_name'; cd $PWD; end" >>$bookmark_file
            source $bookmark_file
            echo "Bookmark '$bookmark_name' added for: $PWD"
        end

        function bookmarks
            set bookmark_file ~/.config/fish/bookmarks.fish
            if test -f $bookmark_file
                echo "Bookmarks:"
                grep "function " $bookmark_file | sed 's/function //' | sed "s/ --description.*//"
            else
                echo "No saved bookmarks"
                echo "Add bookmark: bookmark <name>"
            end
        end

        function unbookmark
            if test (count $argv) -eq 0
                echo "Usage: unbookmark <name>"
                bookmarks
                return 1
            end
            set bookmark_name $argv[1]
            set bookmark_file ~/.config/fish/bookmarks.fish
            if test -f $bookmark_file
                functions -e $bookmark_name
                sed -i "/function $bookmark_name /d" $bookmark_file
                echo "Bookmark '$bookmark_name' removed"
            else
                echo "Bookmark file not found"
            end
        end

        # ============================================
        # NAVIGATION HISTORY
        # ============================================

        function dirhistory
            dirs -v
        end

        function d
            if test (count $argv) -eq 0
                dirhistory
                return
            end
            cd ~$argv[1]
        end

        function find-dir
            if test (count $argv) -eq 0
                echo "Usage: find-dir <path_fragment>"
                return 1
            end
            dirs -v | grep -i $argv[1]
        end

        # ============================================
        # FILE SEARCH
        # ============================================

        function findf
            if test (count $argv) -eq 0
                echo "Usage: findf <filename>"
                return 1
            end
            find . -type f -name "*$argv[1]*" 2>/dev/null
        end

        function findd
            if test (count $argv) -eq 0
                echo "Usage: findd <dirname>"
                return 1
            end
            find . -type d -name "*$argv[1]*" 2>/dev/null
        end

        function findall
            if test (count $argv) -eq 0
                echo "Usage: findall <name>"
                return 1
            end
            find . -name "*$argv[1]*" 2>/dev/null
        end

        function ff
            if test (count $argv) -eq 0
                echo "Usage: ff <pattern>"
                return 1
            end
            fd $argv[1] . 2>/dev/null || find . -type f -iname "*$argv[1]*" 2>/dev/null
        end

        # ============================================
        # ARCHIVES
        # ============================================

        function tarz
            if test (count $argv) -eq 0
                echo "Usage: tarz <archivename> <files...>"
                return 1
            end
            tar -czf $argv[1].tar.gz $argv[2..-1]
            echo "Archive created: $argv[1].tar.gz"
        end

        function tarbz
            if test (count $argv) -eq 0
                echo "Usage: tarbz <archivename> <files...>"
                return 1
            end
            tar -cjf $argv[1].tar.bz2 $argv[2..-1]
            echo "Archive created: $argv[1].tar.bz2"
        end

        function untar
            if test (count $argv) -eq 0
                echo "Usage: untar <archive.tar.gz>"
                return 1
            end
            tar -xzf $argv[1]
            echo "Extracted: $argv[1]"
        end

        function unzip-all
            for file in *.zip
                if test -f $file
                    echo "Extracting: $file"
                    unzip $file
                end
            end
        end

        # ============================================
        # LINKS
        # ============================================

        function mklink
            if test (count $argv) -ne 2
                echo "Usage: mklink <target> <linkname>"
                return 1
            end
            ln -s $argv[1] $argv[2]
            echo "Link created: $argv[2] -> $argv[1]"
        end

        function find-broken-links
            find -L . -type l
        end

        # ============================================
        # BACKUP
        # ============================================

        function backup
            if test (count $argv) -eq 0
                echo "Usage: backup <file>"
                return 1
            end
            for file in $argv
                if test -e $file
                    cp -r $file $file.backup.(date +%Y%m%d_%H%M%S)
                    echo "Backup created: $file -> $file.backup.*"
                else
                    echo "File does not exist: $file"
                end
            end
        end

        function restore-backup
            if test (count $argv) -eq 0
                echo "Usage: restore-backup <file>"
                return 1
            end
            set file $argv[1]
            set backup_file (ls -t $file.backup.* 2>/dev/null | head -1)
            if test -n "$backup_file" && test -f "$backup_file"
                cp $backup_file $file
                echo "Restored: $backup_file -> $file"
            else
                echo "Backup not found for: $file"
            end
        end

        # ============================================
        # INFORMATION
        # ============================================

        function pwd-info
            echo "Current dir: $PWD"
            echo "Owner: "(stat -c '%U' .)
            echo "Permissions: "(stat -c '%A' .)
            echo "Size: "(du -sh . | cut -f1)
            echo "Files: "(find . -type f | wc -l)
            echo "Directories: "(find . -type d | wc -l)
            echo "Contents:"
            eza -a --color=always --group-directories-first --icons
        end

        # ============================================
        # SWITCHING
        # ============================================

        function toggle-dir
            if not set -q TOGGLE_DIR_OTHER
                set -g TOGGLE_DIR_OTHER $PWD
                cd -
            else
                set temp $PWD
                cd $TOGGLE_DIR_OTHER
                set -g TOGGLE_DIR_OTHER $temp
            end
        end

        # ============================================
        # SMART NAVIGATION
        # ============================================

        function find-project-root
            set current $PWD
            while test $current != /
                if test -d "$current/.git" -o \
                        -f "$current/package.json" -o \
                        -f "$current/Cargo.toml" -o \
                        -f "$current/pyproject.toml" -o \
                        -f "$current/Makefile"
                    cd $current
                    echo "Project root found: $current"
                    return
                end
                set current (dirname $current)
            end
            echo "Project root not found"
        end

        function goto-type
            if test (count $argv) -eq 0
                echo "Usage: goto-type <type>"
                echo "Available types: docs, images, videos, music, downloads"
                return 1
            end
            switch $argv[1]
                case docs documents
                    cd ~/Documents
                case images pics pictures
                    cd ~/Pictures
                case videos movies
                    cd ~/Videos
                case music audio
                    cd ~/Music
                case downloads
                    cd ~/Downloads
                case '*'
                    echo "Unknown type: $argv[1]"
            end
        end

        # ============================================
        # HELP
        # ============================================

        function nav-help --description 'Quick reference with descriptions and original commands'
            # Colors
            set -l green (set_color green) # Short commands
            set -l purple (set_color magenta) # Original commands
            set -l gray (set_color 888) # Descriptions
            set -l bold (set_color -o)
            set -l reset (set_color normal)

            echo "$bold FISH NAVIGATION$reset - $boldDESCRIPTIONS AND ORIGINALS$reset"
            echo "$bold══════════════════════════════════════════════════$reset"

            echo "$bold NAVIGATION:$reset"
            echo "  $green..$reset ../ ....           - Up one level       $purple-> cd ..$reset"
            echo "  $green mkcd$reset <dir>           - Create and enter    $purple-> mkdir -p dir && cd dir$reset"
            echo "  $green mkdirs$reset <dirs...>     - Create multiple     $purple-> mkdir -p dir1 dir2$reset"

            echo "$bold COPY/MOVE:$reset"
            echo "  $green cpc$reset <src> <dst>     - Copy+enter         $purple-> cp -r src dst && cd (dirname dst)$reset"
            echo "  $green mvc$reset <src> <dst>     - Move+enter         $purple-> mv src dst && cd (dirname dst)$reset"
            echo "  $green cpv$reset <src> <dst>     - Copy with progress $purple-> rsync -avP src dst$reset"

            echo "$bold TRASH:$reset"
            echo "  $green trash$reset <files>       - Safe delete         $purple-> mv files ~/.trash/$reset"
            echo "  $green empty-trash$reset         - Clear trash         $purple-> rm -rf ~/.trash/*$reset"
            echo "  $green show-trash$reset          - Show trash          $purple-> eza -al ~/.trash/$reset"
            echo "  $green restore$reset <file>      - Restore file        $purple-> mv ~/.trash/file .$reset"

            echo "$bold VIEW (eza):$reset"
            echo "  $green l$reset                   - Compact grid         $purple-> eza -aG --icons$reset"
            echo "  $green la$reset                  - All files            $purple-> eza -a --group-directories-first$reset"
            echo "  $green ll$reset / $green lss$reset            - Detailed list       $purple-> eza -al$reset"
            echo "  $green lsd$reset                 - Directories only     $purple-> eza -D$reset"
            echo "  $green lsf$reset                 - Files only          $purple-> eza -a | grep -v '/\$'$reset"
            echo "  $green lt$reset                  - Directory tree      $purple-> eza -aT$reset"
            echo "  $green lls$reset                 - Sort by size        $purple-> eza -alS$reset"
            echo "  $green llt$reset                 - Sort by time        $purple-> eza -alt$reset"
            echo "  $green lg$reset                  - With git status     $purple-> eza -al --git$reset"

            echo "$bold BOOKMARKS:$reset"
            echo "  $green bookmark$reset <name>     - Create bookmark      $purple-> echo 'function name; cd \$PWD; end' >> bookmarks.fish$reset"
            echo "  $green bookmarks$reset           - List bookmarks       $purple-> grep 'function ' bookmarks.fish$reset"
            echo "  $green unbookmark$reset <name>   - Remove bookmark      $purple-> sed -i '/function name /d' bookmarks.fish$reset"

            echo "$bold SEARCH:$reset"
            echo "  $green findf$reset <name>       - Find files           $purple-> find . -type f -name '*name*'$reset"
            echo "  $green findd$reset <name>       - Find directories     $purple-> find . -type d -name '*name*'$reset"
            echo "  $green ff$reset <pattern>       - Quick search         $purple-> fd pattern or find -iname$reset"

            echo "$bold ARCHIVES:$reset"
            echo "  $green tarz$reset <n> <files>   - Create tar.gz        $purple-> tar -czf n.tar.gz files$reset"
            echo "  $green untar$reset <archive>    - Extract              $purple-> tar -xzf archive$reset"
            echo "  $green unzip-all$reset          - Unzip all            $purple-> for f in *.zip; unzip \$f$reset"

            echo "$bold BACKUP:$reset"
            echo "  $green backup$reset <file>      - Backup copy          $purple-> cp file file.backup.(date)$reset"
            echo "  $green restore-backup$reset     - Restore backup       $purple-> cp file.backup.* file$reset"

            echo "$bold SYSTEM:$reset"
            echo "  $green toggle-dir$reset         - Switch directories   $purple-> cd between current and previous$reset"
            echo "  $green find-project-root$reset  - Find project root    $purple-> search .git/package.json upward$reset"
            echo "  $green dirhistory$reset         - Navigation history    $purple-> dirs -v$reset"
            echo "  $green d$reset <number>         - Go to entry number    $purple-> cd ~number$reset"

            echo "$bold INFORMATION:$reset"
            echo "  $green dus$reset                - Directory sizes      $purple-> du -sh * | sort -h$reset"
            echo "  $green info$reset <file>        - File info            $purple-> stat file + file -b + wc -l$reset"
            echo "  $green pwd-info$reset           - Directory info       $purple-> du, find, eza$reset"

            echo "$bold QUICK DIRECTORIES:$reset"
            echo "  $green docs$reset               - Documents            $purple-> cd ~/Documents$reset"
            echo "  $green downloads$reset          - Downloads            $purple-> cd ~/Downloads$reset"
            echo "  $green desktop$reset            - Desktop              $purple-> cd ~/Desktop$reset"
            echo "  $green config$reset             - Configs              $purple-> cd ~/.config$reset"
            echo "  $green projects$reset           - Projects             $purple-> cd ~/projects$reset"
            echo "  $green etc$reset / $green var$reset / $green tmp$reset / $green log$reset  - System dirs        $purple-> cd /etc /var /tmp /var/log$reset"

            echo "$bold══════════════════════════════════════════════════$reset"
            echo "$bold All commands:$reset $green functions -a | grep -v __$reset"
            echo "$bold Detailed description:$reset $green functions <command>$reset"
        end

        # Load bookmarks
        if test -f ~/.config/fish/bookmarks.fish
            source ~/.config/fish/bookmarks.fish 2>/dev/null
        end

        # Create bookmark dir if missing
        mkdir -p ~/.config/fish
    end

    # Silent initialization
    if set -q NAV_DEBUG
        echo "All navigation functions ready (lazy loading)"
    end
end
