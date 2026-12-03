## How to add new programs' configs
1. Create a directory `{program}/.config/{program}` inside `stow_home`: `mkdir -p stow_home/nvim/.config/nvim`
This is replicating the location of the program config under the `/home/user` directory (because that's the location we'll pass to stow as the starting point), using the name of the program instead of the user name: `nvim/.config/nvim`
2. Copy or move the contents of the `~/.config/{program}` directory to the created directory: `cp -r ~/.config/nvim stow_home/nvim/.config/nvim` or `mv ~/.config/nvim stow_home/nvim/.config/nvim`

## How to add new programs' configs with `dotstow`
1. Change the `STOW_HOME` variable in the script.
2. Call `dotstow {program}` in the outer directory of the directory or file you want to add (e.g. if you want to add `~/.config/nvim` call `dotstow nvim` in the `~/.config` dir; if you want to add `~/.config/nvim/init.lua` call `dotstow init.lua` in the `~/.config/nvim` dir).
\**Be sure to rename the package with a single file after adding it by unlinking it first, renaming and linking again by a new name*:
```bash
~/cachyos_niri_dots/stow_home $ stow -Dvt ~ init.lua
~/cachyos_niri_dots/stow_home $ mv init.lua nvim
~/cachyos_niri_dots/stow_home $ stow -vt ~ *
```
You can then add more files replicating the structure of the config dir.

## How to apply the changes
The program config directory must be empty.
Call `stow -vt ~ *` (or `stow -vt ~ .` to include dirs starting with `.`) inside the `stow_home` directory, this will replace all directories named as programs inside `stow_home` with symlinks to `stow_home/{program}/.config/{program}/`

## Special note (for me)
# NEVER BACKUP THE NOCTALIA CONFIG BY COPYING `~/.config/noctalia`! USE `noctalia config export`!
