function history_fzf -d "Tìm history full màn hình bằng fzf"
    # 1. Ép Fish đồng bộ lịch sử mới nhất từ tất cả các terminal khác
    history merge

    # 2. Cấu hình fzf 
    set -l query (commandline -b)
    set -l fzf_opts \
        --read0 \
        --print0 \
        --prompt="History > " \
        --preview="echo {}; echo {q}" \
        --preview-window="bottom:10%:wrap" \
        --expect=right \
        --scheme=history \
        --tiebreak=index \
        --bind "ctrl-c:execute-silent(echo -n {} | xclip -selection clipboard)"

    # Lấy kết quả từ fzf (trả về 2 dòng: dòng 1 là phím nhấn, dòng 2 là lệnh được chọn)
    if test -n "$query"
        set -a fzf_opts --query "$query"
    end
    
    history search -z | fzf $fzf_opts | begin
        read -z -l key
        read -z -l selection

        # Nếu nhấn Esc hoặc không có lựa chọn
        if test -z "$key" -a -z "$selection"
            return
        end

        if test "$key" = "right"
            commandline -r "$selection "
        else
            commandline -r "$selection"
            commandline -f execute
        end
    end
end
