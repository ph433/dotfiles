function __on_at_key
    set -l buf (commandline | string collect)
    set -l pos (commandline -C)
    set -l words (string split -n ' ' -- $history[1])
    
    if set -q _at_n; and test "$buf" = "$_at_buf" -a "$pos" = "$_at_pos"
        # bấm @ tiếp: thêm 1 đối số (không lấy tên lệnh)
        if test $_at_n -lt (math (count $words) - 1)
            set -g _at_n (math $_at_n + 1)
        end
    else if test $pos -gt 0; and test (string sub -s $pos -l 1 -- "$buf") = "!"
        set -g _at_n 1
        set -g _at_head (string sub -l (math $pos - 1) -- "$buf" | string collect)
        set -g _at_tail (string sub -s (math $pos + 1) -- "$buf" | string collect)
    else
        set -e _at_n
        commandline -i "@"
        return
    end
    
    set -l start (math (count $words) - $_at_n + 1)
    set -l args (string join ' ' -- $words[$start..-1])
    set -l head "$_at_head$args"
    commandline -r -- "$head$_at_tail"
    commandline -C (string length -- "$head")
    set -g _at_buf (commandline | string collect)
    set -g _at_pos (commandline -C)
end
