function _key_right
    set -eg __key_right_before
    set -eg __key_right_nl

    set -l pos (commandline -C)
    set -l buf (commandline -b | string collect -N)
    set -l len (math (string length -- "$buf") - 1)

    # 0. Visual: chỉ di chuyển
    if test "$fish_bind_mode" = visual
        test $pos -lt $len; and commandline -f forward-single-char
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

        if string match -qr '^[^\n]?\n' -- "$rest"
            set -l cut $pos
            string match -qr '^[^\n]' -- "$rest"; and set cut (math $pos + 1)
            set -l head (string sub -l $cut -- "$buf" | string collect -N)
            set -l line (string split \n -- "$head")[-1]
            set line (string trim -l -- "$line")
            echo "pos=$pos cut=$cut line=[$line] show="(commandline --showing-suggestion; echo $status)" longer="(__key_right_has_longer "$line"; echo $status) >> /tmp/kr.log
            if commandline --showing-suggestion; and __key_right_has_longer "$line"
                set -g __key_right_before "$buf"
                set -g __key_right_nl 1
                if test $cut -gt $pos
                    commandline -f forward-single-char accept-autosuggestion
                else
                    commandline -f accept-autosuggestion
                end
            else
                commandline -f down-line beginning-of-line
            end
        else
            commandline -f forward-single-char
        end
        return
    end

    # 3. Cuối buffer
    set -g __key_right_before "$buf"
    commandline -f forward-bigword
end

function __key_right_has_longer -a line
    test -n "$line"; or return 1
    set -l n (string length -- "$line")

    for l in (history search --contains --case-sensitive --max=20 -- "$line" | string trim -l)
        if test (string length -- "$l") -gt $n; and test (string sub -l $n -- "$l") = "$line"
            return 0
        end
    end
    return 1
end
