-- ===========================================
-- workspaces.lua - Workspace Rules
-- ===========================================
-- hl.workspace_rule({ workspace = "1", default = true })
-- hl.workspace_rule({ workspace = "3" })
hl.workspace_rule({ workspace = "special:magic" })
hl.workspace_rule({ workspace = "special:terminal", on_created_empty = "foot" })
hl.workspace_rule({ workspace = "10", layout = "scrolling", animation = "" })
