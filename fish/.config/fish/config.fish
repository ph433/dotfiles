fish_add_path $HOME/.cargo/bin $HOME/.local/bin $HOME/.fzf/bin

if status is-interactive
    
    abbr -a his "history"
    abbr -a rm "rm -v"
    abbr -a x "xdg-open"
    abbr -a p "printf"
    abbr -a ps "printf '%s'"
    abbr -a --set-cursor='@' -- pA "printf 'var: %s\n' \$@ | cat -A"
    abbr -a --set-cursor='@' -- pAo "printf 'var: %s\n' \$@ | cat -A >> "
    abbr -a hs "history search"
    abbr -a se "set -e"
    abbr -a sl "set -l"
    abbr -a sg "set -g"
    abbr -a sS "set --show"
    abbr -a s "string"
    abbr -a strl "string length --"
    abbr -a sec "string escape"
    abbr -a strc "string collect"
    abbr -a sj "string join"
    abbr -a v "vis"
    abbr -a l "less"
    abbr -a m "more"
    abbr -a c "cat"
    abbr -a cA "cat -A"
    abbr -a h "head"
    abbr -a t "tail"
    abbr -a tf "tail -f"
    abbr -a cp "cp -v"
    abbr -a fD "functions -D"
    abbr -a f "function"
    abbr -a fs "functions"
    abbr -a xi "xclip -selection clipboard"
    abbr -a xo "xclip -selection clipboard -o |"
    abbr -a --set-cursor='%' -- xrg 'xclip -selection clipboard -o | rg "%"'
    abbr -a xto "xclip -selection clipboard -o | tee"
    abbr -a xta "xclip -selection clipboard -o | tee -a"
    abbr -a en 'echo "" >>'
    abbr -a e 'echo'
    abbr -a ev 'echo $' # stand for echo $var
    abbr -a --set-cursor='%' -- ea 'echo "%" >> '
    abbr -a --set-cursor='%' -- eo 'echo "%" > '
    abbr -a --set-cursor -- fdh 'fd -H "%"'
    abbr -a gs "git status"
    abbr -a ga "git add -v"
    abbr -a gp "git push"
    abbr -a gd "git diff"
    abbr -a gdn "git diff --name-only"
    abbr -a gr "git restore"
    abbr -a gl "git log"
    abbr -a gc --set-cursor 'git commit -m "%"'
    abbr -a src "source"
    abbr -a cl "commandline"
    abbr -a b --position command 'begin
'
    abbr -a --set-cursor -- be 'begin'\n'%'\n'end'
    abbr -a --set-cursor -- fe 'function %'\n'end'

    set -g fish_greeting ""
    set -gx LESS -R
    set -g fish_key_bindings fish_vi_key_bindings
    function __init_vi_normal_mode --on-event fish_prompt
        set -g fish_bind_mode default
        set -g fish_cursor_selection_mode exclusive
        functions -e __init_vi_normal_mode
    end
    set -gx fzf_fd_opts --type=d --hidden --follow --exclude=.git --color=always
    stty susp undef
    # Nạp LS_COLORS cho phiên tương tác
    if type -q dircolors
        eval (dircolors -c)
    end
end

function __log_recent_dir --on-variable PWD
    # Tránh kích hoạt log khi đang ở trong subshell hoặc các lệnh thay đổi tạm thời
    if status --is-command-substitution
        return
    end

    # Nếu thư mục hiện tại là $HOME thì bỏ qua không ghi log
    if test "$PWD" = "$HOME"
        return
    end

    # Kiểm tra xem hàm log_recent_dir có đang bận xử lý hay không
    if set -q __is_logging_dir
        return
    end

    # Đặt cờ khóa (Lock) trước khi gọi hàm xử lý
    set -g __is_logging_dir 1

    log_add.sh "$HOME/.cache/dir_recent.log" "$PWD"
    # ~/dwm-flexipatch/dwm_status_update.sh &
    # Xóa cờ khóa sau khi xử lý xong
    set -e __is_logging_dir
end

function log_recent_files --on-event fish_postexec
    # 1. Tách lấy tên lệnh và các tham số
    set -l tokens (string split ' ' $argv[1])
    if test (count $tokens) -eq 0
        return
    end
    set -l cmd $tokens[1]

    # 2. Danh sách các lệnh cần theo dõi
    set -l track_cmds wc rg grep cat bat less more vis nano touch ls eza mkdir
    
    if contains $cmd $track_cmds
        set -l args $tokens[2..-1]
        
        for arg in $args
            # Bỏ qua các option (bắt đầu bằng dấu -)
            if string match -q -- '-*' $arg
                continue
            end

            # Mở rộng dấu ~ thành $HOME
            set -l expanded_arg (string replace -r '^~' $HOME -- $arg)

            # Biến lưu đường dẫn file log đích
            set -l log_file ""
            set -l is_valid 0

            # 3. Phân nhánh kiểm tra và chọn file log
            if test "$cmd" = "mkdir"
                if test -d $expanded_arg
                    set is_valid 1
                    set log_file "$HOME/.cache/dir_recent.log"
                end
            else
                if test -f $expanded_arg
                    set is_valid 1
                    set log_file "$HOME/.cache/nvim_recent.log"
                end
            end

            # 4. Ghi vào file log tương ứng
            if test $is_valid -eq 1
                set -l full_path (realpath -s $expanded_arg)
                set -l timestamp (date +%s)
                
                echo "$timestamp $full_path" >> $log_file
            end
        end        
    end
end

# Ghi mã lỗi sau mỗi lần thực thi lệnh
function _log_cmd_status --on-event fish_postexec
    set -l code $status
    set -l cmd (string trim -- "$argv[1]")
    if test -n "$cmd"
        echo "[$code] $cmd" >> ~/.local/share/fish/status_history.log
    end
end

function __last_arg
    string split -n ' ' -- $history[1] | tail -n 1
end
