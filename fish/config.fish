# Configurar rutas de proyectos
set -gx PROJECT_PATHS "$HOME/Projects" /mnt/d/Obsidian/

# Editor por defecto (git commit, zellij, etc.)
set -gx EDITOR nvim
set -gx VISUAL nvim

# Inicializar Homebrew
if test -f /home/linuxbrew/.linuxbrew/bin/brew
    /home/linuxbrew/.linuxbrew/bin/brew shellenv fish | source
end

# Alias Paths
alias desktop="cd /mnt/c/Users/farfa/OneDrive/Escritorio"
alias downloads="cd /mnt/c/Users/farfa/Downloads"
alias diskD="cd /mnt/d/"
alias obsidian="/mnt/c/users/farfa/AppData/Local/Programs/obsidian/Obsidian.exe"

# Abre archivos/carpetas/URLs con Windows (sin argumentos abre el directorio actual)
function open --description 'Abrir con el explorador de Windows'
    if test (count $argv) -eq 0
        set argv .
    end
    for target in $argv
        if string match -qr '^[a-zA-Z][a-zA-Z0-9+.-]*://' -- $target
            explorer.exe $target
        else if test -e $target
            explorer.exe (wslpath -w $target)
        else
            echo "open: no existe '$target'" >&2
            return 1
        end
    end
    return 0 # explorer.exe siempre devuelve 1
end

# Copia al portapapeles de Windows (UTF-16 para que respete tildes y ñ)
function __to_clipboard
    iconv -f utf-8 -t utf-16le | clip.exe
end

function cpwd --description 'Copiar ruta actual al portapapeles'
    printf '%s' (pwd) | __to_clipboard
end

function cfile --description 'Copiar contenido de un archivo al portapapeles'
    if not test -f "$argv[1]"
        echo "uso: cfile <archivo>" >&2
        return 1
    end
    cat $argv[1] | __to_clipboard
end

# Alias NPM
alias nrd="npm run dev"
alias nrs="npm run start"
alias ni="npm install"

# Alias fish
alias cfish="nvim $HOME/.config/fish/config.fish"
alias cnvim="nvim $HOME/.config/nvim/init.lua"
alias czellij="nvim $HOME/.config/zellij/config.kdl"
alias rfish="source $HOME/.config/fish/config.fish"
alias fzfbat='fzf --preview="bat --theme=gruvbox-dark --color=always {}"'
alias fzfnvim='nvim (fzf --preview="bat --theme=gruvbox-dark --color=always {}")'

# Alias Copy and Paste
alias copy='clip.exe'
alias paste='powershell.exe -Command "Get-Clipboard"'

# Uncommment to activate Tmux as default

starship init fish | source

# if status is-interactive
#     and not set -q TMUX
#     exec tmux
# end

# Comment if you want to use Tmux
#if set -q ZELLIJ
#else
#    zellij
#end

set -l foreground DCD7BA
set -l selection 2D4F67
set -l comment 727169
set -l red C34043
set -l orange FF9E64
set -l yellow C0A36E
set -l green 76946A
set -l purple 957FB8
set -l cyan 7AA89F
set -l pink D27E99

# Syntax Highlighting Colors
set -g fish_color_normal $foreground
set -g fish_color_command $cyan
set -g fish_color_keyword $pink
set -g fish_color_quote $yellow
set -g fish_color_redirection $foreground
set -g fish_color_end $orange
set -g fish_color_error $red
set -g fish_color_param $purple
set -g fish_color_comment $comment
set -g fish_color_selection --background=$selection
set -g fish_color_search_match --background=$selection
set -g fish_color_operator $green
set -g fish_color_escape $pink
set -g fish_color_autosuggestion $comment

# Completion Pager Colors
set -g fish_pager_color_progress $comment
set -g fish_pager_color_prefix $cyan
set -g fish_pager_color_completion $foreground
set -g fish_pager_color_description $comment

# Overrides
set -g theme_newline_cursor yes
set -g theme_display_date no

# opencode
fish_add_path /home/alex/.opencode/bin
