fish_add_path $HOME/.cargo/bin $HOME/.local/bin $HOME/.fzf/bin

if status is-interactive
    
    abbr -a his "history"
    abbr -a d "diff -u"
    abbr -a rm "rm -v"
    abbr -a mv "mv -v"
    abbr -a x "xdg-open"
    abbr -a p "printf"
    abbr -a ps "printf '%s'"
    abbr -a --set-cursor='@' -- pA "printf 'var: %s\n' \$@ | cat -A"
    abbr -a --set-cursor='@' -- pAo "printf 'var: %s\n' \$@ | cat -A >> "
    abbr -a hs "history search"
    abbr -a se "set -e"
    abbr -a sl "set -l"
    abbr -a sg "set -g"
    abbr -a sS "set --show"
    abbr -a s "string"
    abbr -a strl "string length --"
    abbr -a sec "string escape"
    abbr -a strc "string collect"
    abbr -a sj "string join"
    abbr -a v "vis"
    abbr -a l "less"
    abbr -a m "more"
    abbr -a c "cat"
    abbr -a cA "cat -A"
    abbr -a h "head"
    abbr -a t "tail"
    abbr -a tf "tail -f"
    abbr -a cp "cp -v"
    abbr -a fD "functions -D"
    abbr -a fS "funcsave"
    abbr -a f "function"
    abbr -a fs "functions"
    abbr -a xi "xclip -selection clipboard"
    abbr -a xo "xclip -selection clipboard -o |"
    abbr -a --set-cursor='%' -- xrg 'xclip -selection clipboard -o | rg "%"'
    abbr -a xto "xclip -selection clipboard -o | tee"
    abbr -a xta "xclip -selection clipboard -o | tee -a"
    abbr -a en 'echo "" >>'
    abbr -a e 'echo'
    abbr -a ev 'echo $' # stand for echo $var
    abbr -a --set-cursor='%' -- ea 'echo "%" >> '
    abbr -a --set-cursor='%' -- eo 'echo "%" > '
    abbr -a --set-cursor -- fdh 'fd -H "%"'
    abbr -a gs "git status"
    abbr -a ga "git add -v"
    abbr -a gp "git push"
    abbr -a gd "git diff"
    abbr -a gdn "git diff --name-only"
    abbr -a gr "git restore"
    abbr -a gl "git log"
    abbr -a gls "git ls-files"
    abbr -a gS "git show"
    abbr -a glo "git log --oneline"
    abbr -a gc --set-cursor 'git commit -m "%"'
    abbr -a src "source"
    abbr -a cl "commandline"
    abbr -a --set-cursor -- b (printf 'begin\n%%' | string collect)
    abbr -a --set-cursor -- be 'begin'\n'%'\n'end'
    abbr -a --set-cursor -- fe 'function %'\n'end'

    set -g fish_greeting ""
    set -gx LESS -R
    set -g fish_key_bindings fish_vi_key_bindings
    function __init_vi_normal_mode --on-event fish_prompt
        functions -e __init_vi_normal_mode

        functions __fish_vi_key_bindings_on_mode_change \
            | string replace -ar '(fish_cursor_end_mode\s+)inclusive' '${1}exclusive' \
            | source
        
        set -g fish_bind_mode default
        set -g fish_cursor_selection_mode inclusive
        set -g fish_cursor_end_mode exclusive
    end
    
    set -gx fzf_fd_opts --type=d --hidden --follow --exclude=.git --color=always
    stty susp undef
    log_recent_files
    __log_recent_dir
    # Nạp LS_COLORS cho phiên tương tác
    if type -q dircolors
        eval (dircolors -c)
    end
end

function __last_arg
    string split -n ' ' -- $history[1] | tail -n 1
end
