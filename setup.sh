#!/usr/bin/env bash

echo "==> Fixing kde-material-you-colors icon theme..."
sed -i 's/^iconslight = .*/iconslight = Papirus/' ~/.config/kde-material-you-colors/config.conf
sed -i 's/^iconsdark = .*/iconsdark = DynamicTheme/' ~/.config/kde-material-you-colors/config.conf
echo "    Done: iconslight=Papirus, iconsdark=DynamicTheme"

echo "==> Writing execs.lua..."
cat << 'LUA' > ~/.config/hypr/custom/execs.lua
hl.on("hyprland.start", function()
    -- Fix gaps_out (Lua wrapper bug workaround)
    hl.exec_cmd("hyprctl eval \"hl.config({ general = { gaps_out = 8 } })\"")

    -- Start apps minimized to tray
    hl.exec_cmd("/home/aqua/.appimages/beeper.appimage --hidden")
    hl.exec_cmd("ayugram-desktop -startintray")
end)
LUA
echo "    Done: ~/.config/hypr/custom/execs.lua"

echo ""
echo "All done! Reload Hyprland to apply."
