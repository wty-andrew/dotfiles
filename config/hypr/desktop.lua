hl.monitor({
    output   = "DP-1",
    mode     = "highres",
    position = "0x0",
    scale    = 1.6,
})

hl.monitor({
    output    = "HDMI-A-1",
    mode      = "highres",
    position  = "auto",
    scale     = 1,
    transform = 1,
})

hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "4", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "5", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "6", monitor = "DP-1", persistent = true })
hl.workspace_rule({ workspace = "7", monitor = "HDMI-A-1", persistent = true })
hl.workspace_rule({ workspace = "8", monitor = "HDMI-A-1", persistent = true })
hl.workspace_rule({ workspace = "9", monitor = "HDMI-A-1", persistent = true })
hl.workspace_rule({ workspace = "10", monitor = "HDMI-A-1", persistent = true })
hl.workspace_rule({ workspace = "11", monitor = "HDMI-A-1", persistent = true })
hl.workspace_rule({ workspace = "12", monitor = "HDMI-A-1", persistent = true })

hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox-nightly"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("chromium-browser"))
hl.bind("SUPER + Z", hl.dsp.exec_cmd("zen"))

hl.window_rule({
    match = { class = ".*__debug.*" },
    workspace = "6 silent",
    monitor = "DP-1 silent",
    no_initial_focus = true,
    render_unfocused = true,
})


hl.window_rule({
    match = {
        class = "chromium-browser" ,
        initial_title = ".*BrowserOS neo.*",
    },
    workspace = "special:magic-1 silent",
})
