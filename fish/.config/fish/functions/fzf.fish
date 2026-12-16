function fzf
    printf '\e]2;fzf\a' >/dev/tty
    
    command fzf $argv
    set -l ret $status
    
    set -l cmd (status current-commandline)
    set -l title (fish_title $cmd | string join ' ')
    printf '\e]2;%s\a' "$title" >/dev/tty
    
    return $ret
end
