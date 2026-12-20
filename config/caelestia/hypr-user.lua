hl.bind("ALT + S", hl.dsp.exec_cmd("spotify"))
hl.bind("SUPER + A", hl.dsp.exec_cmd("codium"))
hl.bind("ALT + A", hl.dsp.exec_cmd("code-oss"))
hl.window_rule({
    name = "wispr-flow-overlay",
    match = {
        class = "^(wispr-flow)$",
        title = "^(Status)$",
    },
    float = true,
    pin = true,
    border_size = 0,
    no_shadow = true,
    no_blur = true,
    no_anim = true,
    no_focus = true,
    no_initial_focus = true,
    no_dim = true,
})
