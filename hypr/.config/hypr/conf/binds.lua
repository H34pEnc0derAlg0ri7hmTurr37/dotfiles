local programs = require("conf.programs")

local mod = programs.mainMod

--- ==================================================================================================
--- ------------------------------------------HYPRLAND/LOCK-------------------------------------------
--- ==================================================================================================

-- Exit Hyprland
hl.bind(mod .. " + SHIFT + M",
	hl.dsp.exit())

-- Reload configuration
hl.bind(mod .. " + SHIFT + R",
	hl.dsp.exec_cmd("hyprctl reload"))

-- Lock
hl.bind(mod .. " + L",
    hl.dsp.exec_cmd("hyprlock"))

--- ==================================================================================================
--- ---------------------------------------------PROGRAMS---------------------------------------------
--- ==================================================================================================

-- Terminal
hl.bind(mod .. " + RETURN",
    hl.dsp.exec_cmd(programs.terminal))

-- File manager
hl.bind(mod .. " + E",
    hl.dsp.exec_cmd(programs.filemanager))

-- Application launcher
hl.bind(mod .. " + D",
	hl.dsp.exec_cmd(programs.menu))

-- Browser
hl.bind(mod .. " + B",
	hl.dsp.exec_cmd(programs.browser))

-- Discord
hl.bind(mod .. "+ SHIFT + D",
    hl.dsp.exec_cmd(programs.discord))

--- ==================================================================================================
--- ----------------------------------------WINDOW-MANAGEMENT-----------------------------------------
--- ==================================================================================================

-- Close window
hl.bind(mod .. " + Q",
	hl.dsp.window.close())

-- Fullscreen
hl.bind(mod .. " + F",
	hl.dsp.window.fullscreen({}))

-- Toggle floating
hl.bind(mod .. " + V",
	hl.dsp.window.float({ action = "toggle" }))

-- Windows movement
hl.bind(mod .. " + SHIFT + LEFT",
	hl.dsp.window.move({direction = "left"}))

hl.bind(mod .. " + SHIFT + RIGHT",
	hl.dsp.window.move({direction = "right"}))

hl.bind(mod .. " + SHIFT + UP",
	hl.dsp.window.move({direction = "up"}))

hl.bind(mod .. " + SHIFT + DOWN",
	hl.dsp.window.move({direction = "down"}))

-- Window navigation
hl.bind(mod .. " + LEFT",
	hl.dsp.focus({direction = "left"}))

hl.bind(mod .. " + RIGHT",
	hl.dsp.focus({direction = "right"}))

hl.bind(mod .. " + UP",
	hl.dsp.focus({direction = "up"}))

hl.bind(mod .. " + DOWN",
	hl.dsp.focus({direction = "down"}))

--- ==================================================================================================
--- -----------------------------------------MULTIMEDIA/TOOLS-----------------------------------------
--- ==================================================================================================

-- Screenshots
hl.bind("PRINT",
	hl.dsp.exec_cmd('mkdir -p "$HOME/Pictures" && grim -g "$(slurp)" "$HOME/Pictures/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"'))

-- Multimedia
hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true })

hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true })

hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true })

hl.bind("XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true })

hl.bind("XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
    { locked = true, repeating = true })

hl.bind("XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
    { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",
    hl.dsp.exec_cmd("playerctl next"),
    { locked = true })

hl.bind("XF86AudioPrev",
    hl.dsp.exec_cmd("playerctl previous"),
    { locked = true })

hl.bind("XF86AudioPlay",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true })

hl.bind("XF86AudioPause",
    hl.dsp.exec_cmd("playerctl play-pause"),
    { locked = true })
