function _key_right
    set -eg __key_right_before

    set -l pos (commandline -C)
    set -l buf (commandline -b | string collect -N)
    set -l len (math (string length -- "$buf") - 1)

    # 0. Visual: chỉ di chuyển
    if test "$fish_bind_mode" = visual
        if test $pos -lt $len
            commandline -C (math $pos + 1)
        end
        return
    end

    # 1. Buffer rỗng
    if test $len -eq 0
        fzfrecentdir
        return
    end

    # 2. Giữa buffer
    if test $pos -lt $len
        set -l rest (string sub -s (math $pos + 1) -- "$buf" | string collect -N)

        if string match -qr '^\n' -- "$rest"; and commandline --showing-suggestion
            commandline -f forward-bigword
        else
            commandline -C (math $pos + 1)
        end
        return
    end

    # 3. Cuối buffer: lưu trạng thái rồi thử nhận gợi ý
    set -g __key_right_before "$buf"
    commandline -f forward-bigword
end

function __key_right_after
    set -q __key_right_before; or return

    set -l before "$__key_right_before"
    set -eg __key_right_before

    set -l after (commandline -b | string collect -N)

    # Không nhận thêm được ký tự nào
    if test "$before" = "$after"
        fzfrecentdir
    end
end
