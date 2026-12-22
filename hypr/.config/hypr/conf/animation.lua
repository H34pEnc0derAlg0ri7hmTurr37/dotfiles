hl.config({
    animations = {
        enabled = true,
    },
})

-- Curves
hl.curve("easeIn", { type = "bezier", points = { {.35, 0}, {1, 1} } })
hl.curve("easeOut", { type = "bezier", points = { {0, 0}, {.5, 1} } })
hl.curve("easeInOut", { type = "bezier", points = { {.4, 0}, {.6, 1} } })

-- Windows
hl.animation({ leaf = "windowsIn", enabled = true, speed = 5, bezier = "easeIn", style = "slide top"})
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "easeOut", style = "slide bottom"})
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "easeInOut"})

-- Workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 7, bezier = "easeInOut", style = "slide fade"})