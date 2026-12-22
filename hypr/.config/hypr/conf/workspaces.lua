local programs = require("conf.programs")

local mod = programs.mainMod
-- Workspaces configuration

local workspaces = {
	{ key = "ampersand", 	id = 1}, -- &
	{ key = "eacute", 		id = 2}, -- é
	{ key = "quotedbl", 	id = 3}, -- "
	{ key = "apostrophe", 	id = 4}, -- '
	{ key = "parenleft", 	id = 5}, -- (
	{ key = "minus", 		id = 6}, -- -
	{ key = "egrave", 		id = 7}, -- è
	{ key = "underscore", 	id = 8}, -- _
	{ key = "ccedilla", 	id = 9}, -- ç
	{ key = "agrave", 		id = 10} -- à
}

for _, ws in ipairs(workspaces) do

	--Switch workspace
	hl.bind(mod .. "+" .. ws.key,
		hl.dsp.focus({workspace = ws.id})
	)

	-- Move windows to workspace
	hl.bind(mod .. " + SHIFT +" .. ws.key,
		hl.dsp.window.move(
			{workspace = ws.id,
			follow = true}))
end
