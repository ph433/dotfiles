function accept_suggestion_cut_head
    set -l typed (commandline | string collect)
    set -l full (history search --prefix --case-sensitive --max=1 -- $typed | string collect)
    test -n "$full"; or set full $typed
    # bỏ từ đầu tiên (tên lệnh), giữ dấu cách và phần còn lại
    commandline -r -- (string replace -r '^\s*\S+' '' -- $full | string collect)
    commandline -C 0
end
