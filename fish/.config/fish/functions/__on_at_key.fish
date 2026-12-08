function __on_at_key
    set -l token (commandline -t)
    if test "$token" = "!"
        commandline -t ""
        set -l last_arg (string split -n ' ' -- $history[1] | tail -n 1)
        commandline -i -- "$last_arg"
    else
        commandline -i "@"
    end
end
