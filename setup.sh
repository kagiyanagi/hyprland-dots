#!/usr/bin/env bash

echo "==> Fixing kde-material-you-colors icon theme..."
sed -i 's/^iconslight = .*/iconslight = Papirus/' ~/.config/kde-material-you-colors/config.conf
sed -i 's/^iconsdark = .*/iconsdark = Papirus/' ~/.config/kde-material-you-colors/config.conf
echo "    Done: iconslight=Papirus, iconsdark=Papirus/"

echo "==> Appling custom end_4 configs..."
cp execs.lua ~/.config/hypr/custom/execs.lua
cp general.lua ~/.config/hypr/custom/general.lua
cp keybinds.lua ~/.config/hypr/custom/keybinds.lua
cp variables.lua ~/.config/hypr/custom/variables.lua

echo "Done: reboot"
