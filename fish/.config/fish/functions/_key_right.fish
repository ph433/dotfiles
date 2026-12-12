function _key_right
    # 1. dòng lệnh rỗng -> mở thư mục gần đây
    set -l buf (commandline | string collect)
    if test -z "$buf"
        fzfrecentdir
        return
    end

    # 2. giữa dòng -> sang phải 1 ký tự
    set -l pos (commandline -C)
    if test $pos -lt (string length -- "$buf")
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
