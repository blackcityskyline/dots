-- ===========================================
-- workspaces.lua - Workspace Rules
-- ===========================================
-- hl.workspace_rule({ workspace = "1", default = true })
-- hl.workspace_rule({ workspace = "3" })
hl.workspace_rule({ workspace = "special:magic" })
hl.workspace_rule({ workspace = "special:terminal" })
hl.workspace_rule({ workspace = "10", layout = "scrolling", animation = "" })

-- `on_created_empty` is deprecated in 0.57: spawn foot when the empty special
-- workspace appears instead of relying on the workspace rule field.
hl.on("workspace.created", function(ws)
	if ws and ws.addressable_name == "special:terminal" and ws.is_empty then
		hl.exec_cmd("foot")
	end
end)
