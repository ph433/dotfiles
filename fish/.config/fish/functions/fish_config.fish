function fish_config
    if test "$argv" = "theme choose default --no-override"
        return 0
    end
    source $__fish_data_dir/functions/fish_config.fish
    fish_config $argv
end
