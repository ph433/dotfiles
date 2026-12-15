function __smart_key_exec --description "Gõ phím tắt thông minh cho Fish Shell"
    # Thêm [1] để đảm bảo luôn lấy giá trị đầu tiên (số nguyên duy nhất)
    set -l cursor_pos (commandline -C)[1]
    set -l cmd_len (__cmd_len)
    set -l key $argv[1]
    set -l target_cmd $argv[2]
    set -l current_cmd (commandline | string trim)
    if contains -- "$key" up down; and test (count (commandline)) -gt 1
        commandline -f $key-line
        return
    end
    
    if test -z "$current_cmd"
        # 1. Khi dòng lệnh RỖNG:
        switch $key
            case ctrl-a backspace delete ctrl-backspace ctrl-delete
                # Chạy pwd (hoặc target_cmd) chuẩn qua commandline execute
                commandline -r "$target_cmd"
                commandline -f execute
            case down
                echo "fix later (find the dir from home or cur dir)"
                commandline -f repaint
            case up
                history_fzf
            case 'end'
                echo "fix later (find the dir from home or cur dir)"
                commandline -f repaint
            case home
                echo "fix later home (find the dir from home or cur dir)"
                commandline -f repaint
            case left
                fzfrecent
            case space
                commandline -i "$history[1] "
            case enter
                echo
                pwd
                commandline -f repaint
            case ctrl-enter
                commandline -r -- $history[1]
                commandline -f execute
            case '*'
                # Các phím số (1, 2, 3...): Eval trực tiếp & repaint
                eval $target_cmd
                commandline -f repaint
        end
    else
        switch $key
            case ctrl-a
                commandline -f clear-screen
            case ctrl-backspace
                commandline -f backward-kill-token
            case ctrl-delete
                commandline -f kill-token
            case down
                fzf_menu
            case up
                history_fzf
            case 'end'
                commandline -f end-of-line
            case home
                commandline -f beginning-of-line
            case left
                if test "$cursor_pos" -eq 0
                    fzfrecent
                else
                    commandline -f backward-char
                end
            case space
            # 1. con trỏ đang giữa một token: tách token ra rồi mới mở rộng abbr
            set -l buf (commandline | string collect)
            set -l pos (commandline -C)
            if test $pos -lt (string length -- "$buf")
                and not string match -qr '[\s();|&<>"\']' -- (string sub -s (math $pos + 1) -l 1 -- "$buf")
                commandline -i ' '
                commandline -C $pos
                commandline -f expand-abbr forward-char
                return
            end

            # 2. bình thường: mở rộng abbr rồi thêm dấu cách
            set -l tok (commandline -t | string collect)
            set -l cmd (commandline -p | string trim | string collect)
            commandline -f expand-abbr
            # abbr dùng --set-cursor thì không thêm dấu cách
            if test "$cmd" != "$tok"
                or not contains -- "$tok" gc ea eo xrg b be fe fdh ev pA pAo
                commandline -i ' '
            end
            case enter
                commandline -f execute
            case ctrl-enter
                commandline -f accept-autosuggestion execute
            case delete
                commandline -f delete-char
            case backspace
                commandline -f backward-delete-char
            case '*'
                commandline -i "$key"
        end
    end
end

function __cmd_len
    set -l buf (commandline | string collect --no-trim-newlines)
    # commandline in thêm 1 ký tự newline ở cuối nên phải trừ đi
    math (string length -- "$buf") - 1
end
