# Hyprland rice (Dusky-based, Arch Linux)

- `home/` - files that belong in your home directory (many are hidden: use `ls -A`)
- `system/` - files that belong under `/` (`dusky-run` launcher, `orbital` SDDM theme)
- `packages/` - every package explicitly installed on the original PC. This is a
  reference list: it includes drivers and unrelated apps, so pick what you need.

## Before you start

1. Back up your own `~/.config`, `~/.zshrc` and `~/user_scripts`.
2. Install the packages. The `dusky_*` ones in `packages/aur-or-local.txt` are not
   in the official repos; they belong to the Dusky project:
   https://github.com/dusklinux/dusky
   The Waybar, tray and sound features need them. Installing Dusky first, then
   putting these files on top, is probably the easiest route.

## Must be edited for your hardware

- `home/.config/hypr/gpu.lua` - set for an NVIDIA card at a specific PCI address.
  Hyprland may not start on another GPU. Delete it if unsure; it is optional.
- `home/.config/hypr/edit_here/source/monitors.lua` - set for DP-1 and DP-2.
- `home/.config/waybar/scripts/weather.py` - put in your own city and coordinates.

## Install

Run from inside this folder. This overwrites files with the same name.

    cp -a home/. ~/
    sudo install -Dm755 system/usr/local/bin/dusky-run /usr/local/bin/dusky-run
    sudo cp -r system/usr/share/sddm/themes/orbital /usr/share/sddm/themes/

If your username is not `dynarch`, fix the paths and links that contain it:

    grep -rlI /home/dynarch ~/.config ~/.local/share/dusky ~/.local/share/themes ~/user_scripts | xargs -r -d '\n' sed -i "s#/home/dynarch#$HOME#g"
    find ~/.config ~/.local/bin ~/.local/share/dusky -lname '/home/dynarch/*' | while IFS= read -r l; do ln -sfn "$HOME/$(readlink "$l" | cut -d/ -f4-)" "$l"; done

Then log out and start Hyprland.
