function _key_right
    # cho con trỏ ra sau ký tự cuối, ở mọi mode
    set -g fish_cursor_end_mode exclusive
    
    set -l buf (commandline | string collect)
    set -l pos (commandline -C)
    set -l len (string length -- "$buf")
    
    # 0. visual: chỉ di chuyển, không accept, không fzf
    if test "$fish_bind_mode" = visual
        if test $pos -lt $len
            commandline -C (math $pos + 1)
        end
        return
    end
    
    # 1. dòng lệnh rỗng -> mở thư mục gần đây
    if test -z "$buf"
        fzfrecentdir
        return
    end
    
    # 2. giữa dòng -> sang phải 1 ký tự
    if test $pos -lt $len
        commandline -C (math $pos + 1)
        return
    end
    
    # 3. cuối dòng: chỉ nhận gợi ý khi nó thật sự thêm chữ
    set -l last (history search --prefix --case-sensitive --max=1 -- "$buf" | string collect)
    if commandline --showing-suggestion; and test "x$last" != "x$buf"
        commandline -f forward-bigword
    else
        fzfrecentdir
    end
end
