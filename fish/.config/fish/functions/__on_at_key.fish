function __on_at_key
    set -l buf (commandline | string collect)
    set -l pos (commandline -C)
    if test $pos -gt 0; and test (string sub -s $pos -l 1 -- "$buf") = "!"
        set -l last_arg (string split -n ' ' -- $history[1])[-1]
        set -l head (string sub -l (math $pos - 1) -- "$buf" | string collect)
        set -l tail (string sub -s (math $pos + 1) -- "$buf" | string collect)
        commandline -r -- "$head$last_arg$tail"
        commandline -C (string length -- "$head$last_arg")
    else
        commandline -i "@"
    end
end
