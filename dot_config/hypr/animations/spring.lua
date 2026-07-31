-- Spring animations

hl.curve("spring_layer", { type = "spring", mass = 1, stiffness = 60, dampening = 14 })
hl.curve("spring_window", { type = "spring", mass = 1, stiffness = 65, dampening = 14 })
hl.curve("spring_open", { type = "spring", mass = 1, stiffness = 35, dampening = 8 })
hl.curve("spring_workspace", { type = "spring", mass = 1.3, stiffness = 30, dampening = 10 })
hl.curve("spring_special", { type = "spring", mass = 1, stiffness = 30, dampening = 8 })

-- Fade
hl.animation({ leaf = "fade", enabled = true, speed = 2, spring = "spring_window" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1, spring = "spring_window" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1, spring = "spring_window" })
hl.animation({ leaf = "fadeSwitch", enabled = true, speed = 1, spring = "spring_window" })
hl.animation({ leaf = "fadeShadow", enabled = true, speed = 1, spring = "spring_window" })
hl.animation({ leaf = "fadeDim", enabled = true, speed = 1, spring = "spring_window" })
hl.animation({ leaf = "fadeLayers", enabled = true, speed = 1, spring = "spring_layer" })

-- Border (disabled for performance)
hl.animation({ leaf = "border", enabled = false })
hl.animation({ leaf = "borderangle", enabled = false })

-- Layers
hl.animation({ leaf = "layers", enabled = true, speed = 2, spring = "spring_layer", style = "fade" })
-- hl.animation({ leaf = "layersIn", enabled = true, speed = 2, spring = "spring_layer", style = "fade" })
-- hl.animation({ leaf = "layersOut", enabled = true, speed = 2, spring = "spring_layer", style = "fade" })

-- Windows
hl.animation({ leaf = "windows", enabled = true, speed = 1, spring = "spring_window", style = "gnomed" })
-- hl.animation({ leaf = "windowsIn", enabled = true, speed = 1.5, spring = "spring_window", style = "gnomed" })
-- hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.5, spring = "spring_window", style = "gnomed" })
-- hl.animation({ leaf = "windowsMove", enabled = true, speed = 1.5, spring = "spring_window", style = "gnomed" })

-- Workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 1, spring = "spring_workspace" })
-- hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1, spring = "spring_workspace" })
-- hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1, spring = "spring_workspace" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 1, spring = "spring_special", style = "slidevert" })
-- hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 1, bezier = "smooth" })
-- hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 1, bezier = "smooth" })
