function fish_greeting
	set_color yellow
	cat $__fish_config_dir/fish.txt
	set_color normal
	date +"%T"
end
