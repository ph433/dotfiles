function fish_user_key_bindings
    set -l mode default
    bind --mode $mode ctrl-home beginning-of-buffer
    bind --mode $mode ctrl-end end-of-buffer

    bind --mode $mode up 'history_fzf'
    bind --mode $mode right '_key_right'
    bind --mode $mode down '__smart_key_exec down'
    bind --mode $mode left '__smart_key_exec left'
    bind --mode $mode backspace '__smart_key_exec backspace ls'
    bind --mode $mode delete '__smart_key_exec delete lta'
    bind --mode $mode home '__smart_key_exec home'
    bind --mode $mode end '__smart_key_exec end'
    bind --mode $mode space '__smart_key_exec space'
    bind --mode $mode enter '__smart_key_exec enter'
    bind --mode $mode ctrl-enter '__smart_key_exec ctrl-enter'
    bind --mode $mode insert '__smart_key_exec insert'
    bind --mode $mode pageup '__smart_key_exec pageup'
    bind --mode $mode pagedown '__smart_key_exec pagedown'
    
    bind --mode $mode ctrl-a '__smart_key_exec ctrl-a pwd'
    bind --mode $mode ctrl-x 'fish_clipboard_copy; commandline -r ""'
    bind --mode $mode ctrl-y 'redo'
    bind --mode $mode printscreen 'run_cmd_to_clipboard'
    bind --mode $mode ctrl-backspace '__smart_key_exec ctrl-backspace ll'
    bind --mode $mode ctrl-delete '__smart_key_exec ctrl-delete tree'
    bind --mode $mode ! 'bind_bang'
    bind --mode $mode @ '__on_at_key'
    bind --mode $mode ctrl-p 'fzf_menu_git'
    bind --mode $mode ctrl-left 'backward-word'
    bind --mode $mode ctrl-tab _key_ctrl_tab
    bind --mode $mode ctrl-right 'forward-word'
    bind --mode $mode shift-up 'cd ..; commandline -f repaint'
    bind --mode $mode ctrl-r '__smart_history_pager myhist'
    bind --mode $mode tab '__smart_pager_switch mypager'
    bind --mode $mode escape '__smart_pager_switch mypager search'
    fish_user_key_bindings_mypager
    fish_user_key_bindings_select
    
    # set -g fish_bind_mode default
end
