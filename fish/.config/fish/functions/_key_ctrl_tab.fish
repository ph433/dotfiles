function _key_ctrl_tab
    set -l buf (commandline | string collect)
    if test -z "$buf"
        commandline -r -- $history[1]
    else
        commandline -f accept-autosuggestion
    end
    commandline -f beginning-of-buffer kill-bigword
end
