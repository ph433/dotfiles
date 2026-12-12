function fish_user_key_bindings_select
    # bắt đầu bôi đen
    bind --mode default shift-right      -m select begin-selection forward-char
    bind --mode default shift-left       -m select begin-selection backward-char
    bind --mode default ctrl-shift-right -m select begin-selection forward-word
    bind --mode default ctrl-shift-left  -m select begin-selection backward-word
    bind --mode default shift-home       -m select begin-selection beginning-of-line
    bind --mode default shift-end        -m select begin-selection end-of-line
    bind --mode default ctrl-shift-home  -m select begin-selection beginning-of-buffer
    bind --mode default ctrl-shift-end   -m select begin-selection end-of-buffer
    bind --mode default shift-up   -m select begin-selection __sel_up
    bind --mode default shift-down -m select begin-selection __sel_down

    # trong lúc bôi đen
    bind --mode select shift-right      forward-char
    bind --mode select shift-left       backward-char
    bind --mode select ctrl-shift-right forward-word
    bind --mode select ctrl-shift-left  backward-word
    bind --mode select shift-home       beginning-of-line
    bind --mode select shift-end        end-of-line
    bind --mode select ctrl-shift-home  beginning-of-buffer
    bind --mode select ctrl-shift-end   end-of-buffer
    bind --mode select shift-up   __sel_up
    bind --mode select shift-down __sel_down

    # bỏ chọn
    bind --mode select right  -m default end-selection forward-char
    bind --mode select left   -m default end-selection backward-char
    bind --mode select up   -m default end-selection __sel_up
    bind --mode select down -m default end-selection __sel_down
    bind --mode select home -m default end-selection beginning-of-line
    bind --mode select end  -m default end-selection end-of-line
    bind --mode select ctrl-left  -m default end-selection backward-word
    bind --mode select ctrl-right -m default end-selection forward-word
    bind --mode select ctrl-home  -m default end-selection beginning-of-buffer
    bind --mode select ctrl-end   -m default end-selection end-of-buffer
    bind --mode select escape -m default end-selection

    # thao tác trên vùng chọn
    bind --mode select ctrl-c    -m default fish_clipboard_copy end-selection
    bind --mode select ctrl-x    -m default fish_clipboard_copy kill-selection end-selection
    bind --mode select backspace -m default kill-selection end-selection
    bind --mode select delete    -m default kill-selection end-selection
    bind --mode select ctrl-v    -m default kill-selection end-selection fish_clipboard_paste

    # gõ ký tự thì thay thế vùng chọn
    for char in (string split '' '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ!"#$%&\'()*+,-./:;<=>?@[\]^_`{|}~')
        bind --mode select $char -m default kill-selection end-selection self-insert
    end
    bind --mode select space -m default kill-selection end-selection self-insert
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
