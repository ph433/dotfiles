function fish_user_key_bindings_select
    set -l keys  shift-right  shift-left    ctrl-shift-right ctrl-shift-left shift-home        shift-end   ctrl-shift-home     ctrl-shift-end shift-up shift-down
    set -l moves forward-char backward-char forward-word     backward-word   beginning-of-line end-of-line beginning-of-buffer end-of-buffer  __sel_up __sel_down

    for i in (seq (count $keys))
        bind -M default -m visual $keys[$i] begin-selection $moves[$i] repaint-mode
        bind -M visual $keys[$i] $moves[$i]

        set -l normal_key (string replace "shift-" "" -- $keys[$i])
        bind -M visual -m default $normal_key end-selection $moves[$i] repaint-mode
    end

    bind -M visual -m default escape end-selection repaint-mode
    bind -M visual -m default ctrl-c fish_clipboard_copy end-selection repaint-mode
    bind -M visual -m default ctrl-x    fish_clipboard_copy kill-selection end-selection repaint-mode
    bind -M visual -m default backspace kill-selection end-selection repaint-mode
    bind -M visual -m default delete    kill-selection end-selection repaint-mode
    bind -M visual -m default ctrl-v    kill-selection end-selection fish_clipboard_paste repaint-mode
end

function __sel_up
    if test (commandline -L) -gt 1
        commandline -f up-line
    else
        # một dòng thật bị bẻ hàng: lùi đúng một hàng hiển thị
        commandline -C (math "max(0, "(commandline -C)" - $COLUMNS)")
    end
end

function __sel_down
    if test (commandline -L) -lt (commandline | count)
        commandline -f down-line
    else
        set -l len (string length -- (commandline | string collect))
        commandline -C (math "min($len, "(commandline -C)" + $COLUMNS)")
    end
end