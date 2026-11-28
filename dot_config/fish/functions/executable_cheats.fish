function cheats --description "Show terminal cheat sheet"
    set -l category (string lower (echo $argv[1] | string trim))

    set -l red (set_color red)
    set -l green (set_color green)
    set -l yellow (set_color yellow)
    set -l blue (set_color blue)
    set -l magenta (set_color magenta)
    set -l cyan (set_color cyan)
    set -l white (set_color white)
    set -l bold (set_color -o)
    set -l reset (set_color normal)

    if test -z "$category"
        echo "$bold Terminal Cheat Sheets$reset"
        echo "$cyan================================$reset"
        echo ""
        echo "$bold Usage:$reset cheats [category]"
        echo ""
        echo "$bold Categories:$reset"
        echo "  $green basic$reset     - Basic shortcuts"
        echo "  $green nav$reset       - Navigation"
        echo "  $green edit$reset      - Editing"
        echo "  $green history$reset   - Command history"
        echo "  $green process$reset   - Process management"
        echo "  $green kitty$reset     - Kitty-specific"
        echo "  $green fish$reset      - Fish-specific"
        echo "  $green git$reset       - Git commands"
        echo "  $green all$reset       - Show all"
        echo ""
        echo "$yellow Example:$reset cheats nav"
        echo "$yellow Quick access:$reset alias c=cheats"

    else if test "$category" = basic -o "$category" = all
        echo "$bold BASIC SHORTCUTS$reset"
        echo "$cyan--------------------------------$reset"
        echo "$green Ctrl+C$reset     - Interrupt process"
        echo "$green Ctrl+D$reset     - Exit/EOF (in Fish: configured)"
        echo "$green Ctrl+Z$reset     - Suspend process"
        echo "$green Ctrl+L$reset     - Clear screen"
        echo "$green Ctrl+S$reset     - Freeze output"
        echo "$green Ctrl+Q$reset     - Resume output"
        echo "$green Tab$reset        - Autocomplete"
        echo "$green Ctrl+R$reset     - History search"
        echo ""

    else if test "$category" = nav -o "$category" = all
        echo "$bold NAVIGATION$reset"
        echo "$cyan--------------------------------$reset"
        echo "$green Ctrl+A$reset     - Start of line$yellow (works)$reset"
        echo "$green Ctrl+E$reset     - End of line$yellow (works)$reset"
        echo "$green Alt+Left / Ctrl+Left$reset  - Word back"
        echo "$green Alt+Right / Ctrl+Right$reset - Word forward"
        echo "$green Ctrl+F$reset     - Forward char"
        echo "$green Ctrl+B$reset     - Backward char"
        echo "$green Ctrl+XX$reset    - Bash: toggle position"
        echo ""

    else if test "$category" = edit -o "$category" = all
        echo "$bold EDITING$reset"
        echo "$cyan--------------------------------$reset"
        echo "$green Ctrl+W$reset     - Delete word backward$yellow (works)$reset"
        echo "$green Alt+D$reset      - Delete word forward"
        echo "$green Ctrl+U$reset     - Delete to start of line$yellow (works)$reset"
        echo "$green Ctrl+K$reset     - Delete to end of line$yellow (works)$reset"
        echo "$green Ctrl+Backspace$reset - Delete word backward$yellow (in Kitty)$reset"
        echo "$green Ctrl+Delete$reset    - Delete word forward$yellow (in Kitty)$reset"
        echo "$green Alt+Backspace$reset  - Delete word backward"
        echo "$green Ctrl+H$reset     - Delete char backward (like Backspace)"
        echo "$green Ctrl+Y$reset     - Yank (paste last deleted)"
        echo "$green Ctrl+/$reset     - Undo"
        echo ""

    else if test "$category" = history -o "$category" = all
        echo "$bold COMMAND HISTORY$reset"
        echo "$cyan--------------------------------$reset"
        echo "$green Up / Down$reset  - Previous/next command"
        echo "$green Ctrl+P$reset     - Previous command (like Up)"
        echo "$green Ctrl+N$reset     - Next command (like Down)"
        echo "$green Ctrl+R$reset     - Reverse history search"
        echo "$green Ctrl+S$reset     - Forward history search (if enabled)"
        echo "$green Alt+.$reset      - Bash: last argument"
        echo "$green Alt+_$reset      - Fish: last argument$yellow (configured)$reset"
        echo "$green !!$reset         - Repeat last command"
        echo "$green !*$reset         - All args of last command"
        echo "$green !$resetn         - Command number n"
        echo ""

    else if test "$category" = process -o "$category" = all
        echo "$bold PROCESS MANAGEMENT$reset"
        echo "$cyan--------------------------------$reset"
        echo "$green Ctrl+C$reset     - SIGINT (interrupt)$yellow (works)$reset"
        echo "$green Ctrl+Z$reset     - SIGTSTP (suspend)"
        echo "$green Ctrl+\\$reset     - SIGQUIT (quit with dump)"
        echo "$green bg$reset         - Run process in background"
        echo "$green fg$reset         - Bring process to foreground"
        echo "$green jobs$reset       - List background processes"
        echo "$green kill %1$reset    - Kill process #1"
        echo ""

    else if test "$category" = kitty -o "$category" = all
        echo "$bold KITTY-SPECIFIC$reset"
        echo "$cyan--------------------------------$reset"
        echo "$green Ctrl+Shift+Enter$reset - New window"
        echo "$green Ctrl+Shift+N$reset     - New tab"
        echo "$green Ctrl+Shift+W$reset     - Close window"
        echo "$green Ctrl+Shift+Q$reset     - Close tab"
        echo "$green Ctrl+Shift+Right/Left$reset - Switch windows"
        echo "$green Ctrl+Shift+[/]$reset   - Switch tabs"
        echo "$green Ctrl+Shift+C$reset     - Copy"
        echo "$green Ctrl+Shift+V$reset     - Paste"
        echo "$green Ctrl++$reset           - Increase font size"
        echo "$green Ctrl+-$reset           - Decrease font size"
        echo "$green Ctrl+0$reset           - Reset font size"
        echo ""

    else if test "$category" = fish -o "$category" = all
        echo "$bold FISH-SPECIFIC$reset"
        echo "$cyan--------------------------------$reset"
        echo "$green Alt+L$reset      - Word to lowercase$yellow (configured)$reset"
        echo "$green Alt+U$reset      - Word to uppercase$yellow (configured)$reset"
        echo "$green Alt+C$reset      - Capitalize word$yellow (configured)$reset"
        echo "$green Alt+*$reset      - Select all completions"
        echo "$green Alt+Enter$reset  - Accept first completion"
        echo "$green Ctrl+Space$reset - Show all completions"
        echo "$green fish_config$reset- Open Fish web config"
        echo ""

    else if test "$category" = git -o "$category" = all
        echo "$bold GIT COMMANDS$reset"
        echo "$cyan--------------------------------$reset"
        echo "$green gs$reset         - git status"
        echo "$green ga$reset         - git add"
        echo "$green gc$reset         - git commit"
        echo "$green gcm$reset        - git commit -m"
        echo "$green gp$reset         - git push"
        echo "$green gl$reset         - git pull"
        echo "$green gco$reset        - git checkout"
        echo "$green gb$reset         - git branch"
        echo "$green gd$reset         - git diff"
        echo "$green gst$reset        - git stash"
        echo "$green gr$reset         - git remote -v"
        echo "$green glog$reset       - git log --oneline --graph"
        echo ""

    else
        echo "$red Unknown category: $category$reset"
        echo "Available: basic, nav, edit, history, process, kitty, fish, git, all"
    end
end
