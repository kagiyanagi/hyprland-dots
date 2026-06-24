hl.window_rule({
    match = {
        class = ".*"
    },
    no_blur = false
})


hl.layer_rule({
    match = {
        namespace = ".*"
    },
    blur = true,
    ignore_alpha = 0.5,
    xray = false
})

-- Opacity Rule for Kitty (Terminal)
-- hl.window_rule({ match = { class = "^(kitty)$" }, opacity = "0.9" })
-- hl.window_rule({ match = { class = "^(org.kde.dolphin)$" }, opacity = "0.9" })
-- hl.window_rule({ match = { class = "^(org.quickshell)$" },  opacity = "0.9" })
