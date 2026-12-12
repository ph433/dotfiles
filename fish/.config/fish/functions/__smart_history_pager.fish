function __smart_history_pager --description 'Mở history pager và chuyển mode'
    set -l target_mode $argv[1]
    test -z "$target_mode"; and set target_mode mypager
    
    commandline -f history-pager
    set fish_bind_mode $target_mode
end
