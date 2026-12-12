function fish_user_key_bindings_mypager
    # phím chung cho cả hai mode
    for mode in mypager myhist
        for char in (string split '' '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ!"#$%&\'()*+,-./:;<=>?@[\]^_`{|}~')
            bind --mode $mode $char self-insert
        end
        bind --mode $mode space self-insert
        bind --mode $mode backspace backward-delete-char
        bind --mode $mode delete delete-char
        bind --mode $mode enter -m default execute
        bind --mode $mode escape -m default cancel
        bind --mode $mode ctrl-c -m default clear-commandline
        bind --mode $mode up up-line
        bind --mode $mode down down-line
        bind --mode $mode left backward-char
        bind --mode $mode right forward-char
        bind --mode $mode tab complete
    end

    # pager mở bằng Esc / Tab
    bind --mode mypager pageup beginning-of-history
    bind --mode mypager pagedown end-of-history
    bind --mode mypager ctrl-r -m myhist history-pager

    # pager lịch sử (Ctrl+R)
    bind --mode myhist pageup pager-toggle-search

    bind --mode myhist pagedown history-pager
    bind --mode myhist ctrl-r history-pager
end
