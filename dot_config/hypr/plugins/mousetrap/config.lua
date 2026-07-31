return {
	geometry = {
		default = { corner = 4, edge = 2 },
	},
	binds = {},
	-- Adaptive polling: when the cursor isn't near any edge, we poll the
	-- compositor at `idle_ms` instead of `active_ms`. This is the main
	-- lever for idle CPU usage, since most of the time the cursor sits
	-- somewhere in the middle of the screen doing nothing relevant to
	-- hot corners. Set adaptive = false to always poll at active_ms
	-- (matches the old, always-16ms behavior) if you rely on flick
	-- gestures being timed against a perfectly constant sample rate.
	poll = {
		idle_ms = 50,
		active_ms = 16,
		adaptive = true,
	},
}
