-- Bezier curves
hl.curve("material", { type = "bezier", points = { { 0.4, 0.0 }, { 0.2, 1.0 } } })
hl.curve("smooth", { type = "bezier", points = { { 0.4, 0.0 }, { 0.2, 1.0 } } })
hl.curve("overshot", { type = "bezier", points = { { 0.13, 0.99 }, { 0.29, 1.0 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })

-- Layers
hl.animation({ leaf = "layers", enabled = true, speed = 2, bezier = "material", style = "fade" })
-- hl.animation({ leaf = "layersIn", enabled = true, speed = 2, bezier = "material", style = "fade" })
-- hl.animation({ leaf = "layersOut", enabled = true, speed = 2, bezier = "material", style = "fade" })

-- Windows
hl.animation({ leaf = "windows", enabled = true, speed = 1, bezier = "smooth", style = "gnomed" })
-- hl.animation({ leaf = "windowsIn", enabled = true, speed = 1.5, bezier = "gnomed", style = "gnomed" })
-- hl.animation({ leaf = "windowsOut", enabled = true, speed = 1.5, bezier = "gnomed", style = "gnomed" })
-- hl.animation({ leaf = "windowsMove", enabled = true, speed = 1.5, bezier = "gnomed", style = "gnomed" })

-- Workspaces
hl.animation({ leaf = "workspaces", enabled = true, speed = 1, bezier = "overshot" })
-- hl.animation({ leaf = "workspacesIn", enabled = true, speed = 1, bezier = "overshot" })
-- hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1, bezier = "overshot" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 1, bezier = "overshot", style = "slidevert" })
-- hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 1, bezier = "smooth" })
-- hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 1, bezier = "smooth" })
