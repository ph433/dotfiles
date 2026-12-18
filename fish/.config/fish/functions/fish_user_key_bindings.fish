function fish_user_key_bindings
    #NORMAL MODE
    bind ctrl-home beginning-of-buffer
    bind ctrl-end end-of-buffer
    bind ctrl-c clear-commandline
    bind ctrl-z undo
    bind ctrl-y redo
    bind shift-enter 'commandline -i \n (commandline --search-field >/dev/null && echo --search-field)' expand-abbr
    bind up '__smart_key_exec up'
    bind right _key_right __key_right_after
    bind down '__smart_key_exec down'
    bind left '__smart_key_exec left'
    bind backspace '__smart_key_exec backspace ls'
    bind delete '__smart_key_exec delete clear'
    bind home '__smart_key_exec home'
    bind end '__smart_key_exec end'
    bind space '__smart_key_exec space'
    bind -M insert space '__smart_key_exec space'
    bind enter '__smart_key_exec enter'
    bind ctrl-enter '__smart_key_exec ctrl-enter'
    bind insert '__smart_key_exec insert'
    bind pageup '__smart_key_exec pageup'
    bind pagedown '__smart_key_exec pagedown'
    
    bind ctrl-a '__smart_key_exec ctrl-a pwd'
    bind ctrl-x 'kill-whole-line'
    bind ctrl-y 'redo'
    bind printscreen 'run_cmd_to_clipboard'
    bind ctrl-backspace '__smart_key_exec ctrl-backspace ll'
    bind ctrl-delete '__smart_key_exec ctrl-delete tree'
    bind @ '__on_at_key'
    bind ctrl-left 'backward-word'
    bind ctrl-tab _key_ctrl_tab
    bind ctrl-right 'forward-word'
    bind shift-up 'cd ..; commandline -f repaint'
    bind ctrl-r '__smart_history_pager myhist'
    bind tab '__smart_pager_switch mypager'
    bind escape '__smart_pager_switch mypager search'

    #INSERT MODE
    bind -M insert -m default escape cancel repaint-mode
    fish_user_key_bindings_mypager
    fish_user_key_bindings_select
    
    # set -g fish_bind_mode default
end
