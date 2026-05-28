hl.on("hyprland.start", function()
    -- Fix gaps_out (Lua wrapper bug workaround)
    -- hl.exec_cmd("hyprctl eval \"hl.config({ general = { gaps_out = 8 } })\"")

    -- Start apps minimized to tray
    hl.exec_cmd("/home/aqua/.appimages/beeper.appimage --hidden")
    hl.exec_cmd("AyuGram -startintray")
end)
