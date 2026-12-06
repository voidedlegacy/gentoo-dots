function windows --description 'Boot the Windows 11 VM with GPU passthrough (ends the Hyprland session)'
    set -l conn qemu:///system
    set -l vm win11

    set -l state (virsh -c $conn domstate $vm 2>/dev/null)
    if test $status -ne 0
        echo "windows: VM '$vm' not found (is libvirtd running?)" >&2
        return 1
    end
    if test "$state" = running
        echo "windows: $vm is already running" >&2
        return 1
    end

    if not contains -- -y $argv; and not contains -- --yes $argv
        set_color yellow
        echo "This closes Hyprland and hands the GPU, keyboard, mice and headset to Windows."
        echo "Shut Windows down to get back here."
        set_color normal
        read -l -P 'Launch Windows? [y/N] ' answer
        if not string match -qi 'y*' -- $answer
            echo cancelled
            return 1
        end
    end

    virsh -c $conn start $vm
end
