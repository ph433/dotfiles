function __key_right_after
    set -q __key_right_before; or return
    set -l before "$__key_right_before"
    set -eg __key_right_before
    set -l after (commandline -b | string collect -N)
    if set -q __key_right_nl
        set -eg __key_right_nl
        test "$before" = "$after"; and commandline -f forward-char-passive
        return
    end
    test "$before" = "$after"; and fzfrecentdir
end
