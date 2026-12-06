function fish_greeting
    # gentoo swirl (pre-coloured in fish.txt) with a little info panel beside it
    set -l p (set_color a99bd8)
    set -l l (set_color --bold dddaec)
    set -l d (set_color 61538d)
    set -l o (set_color normal)
    set -l rule "$d───────────────────────$o"
    set -l info '' '' '' '' ''
    set -a info "$l""g e n t o o$o"
    set -a info $rule
    set -a info "$p""kernel$o  "(uname -r)
    set -a info "$p""user$o    $USER@"(prompt_hostname)
    set -a info "$p""time$o    "(date +"%a %d %b  %T")
    set -a info $rule
    set -a info "$d""emerge --ask --verbose life$o"
    set -l i 1
    for line in (cat $__fish_config_dir/fish.txt)
        echo "$line  $info[$i]"
        set i (math $i + 1)
    end
end
