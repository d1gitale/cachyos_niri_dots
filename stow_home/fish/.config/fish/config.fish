source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
function fish_greeting
    starship init fish | source
end

fish_add_path /home/digitale/.spicetify
