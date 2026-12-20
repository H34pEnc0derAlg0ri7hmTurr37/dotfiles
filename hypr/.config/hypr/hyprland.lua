
-- ==========================================
-- HYPRLAND - MSI ARCH
-- Minimalist Lua configuration
-- ==========================================

-- ==========================================
-- PROGRAMS
-- ==========================================

local terminal = "kitty"
local fileManager = "thunar"
local menu = "wofi --show drun"
local mainMod = "SUPER"

-- ==========================================
-- MONITORS
-- ==========================================

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

-- ==========================================
-- ENVIRONMENT
-- ==========================================

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORM", "wayland")

-- ==========================================
-- AUTOSTART
-- ==========================================

hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("hyprpaper")
end)

-- ==========================================
-- GENERAL / APPEARANCE
-- ==========================================

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,

        col = {
            active_border = "rgba(aaaaaaff)",
            inactive_border = "rgba(444444aa)",
        },

        resize_on_border = false,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 4,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = false,
        },

        blur = {
            enabled = false,
        },
    },

    input = {
        kb_layout = "fr",
        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
            tap_to_click = true,
            disable_while_typing = true,
        },
    },

    dwindle = {
        preserve_split = true,
    },
})

-- ==========================================
-- ANIMATIONS
-- ==========================================

hl.animation({
    leaf = "global",
    enabled = false,
})

-- ==========================================
-- GESTURES
-- ==========================================

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

-- ==========================================
-- KEYBINDINGS
-- ==========================================

-- Terminal
hl.bind(mainMod .. " + RETURN",
    hl.dsp.exec_cmd(terminal))

-- File manager
hl.bind(mainMod .. " + E",
    hl.dsp.exec_cmd(fileManager))

-- Application launcher
hl.bind(mainMod .. " + D",
    hl.dsp.exec_cmd(menu))

-- Close window
hl.bind(mainMod .. " + Q",
    hl.dsp.window.close())

-- Exit Hyprland
hl.bind(mainMod .. " + SHIFT + M",
    hl.dsp.exit())

-- Reload configuration
hl.bind(mainMod .. " + SHIFT + R",
    hl.dsp.exec_cmd("hyprctl reload"))

-- Fullscreen
hl.bind(mainMod .. " + F",
    hl.dsp.window.fullscreen({}))

-- Toggle floating
hl.bind(mainMod .. " + V",
    hl.dsp.window.float({ action = "toggle" }))

-- ==========================================
-- FOCUS
-- ==========================================

hl.bind(mainMod .. " + LEFT",
    hl.dsp.focus({ direction = "left" }))

hl.bind(mainMod .. " + RIGHT",
    hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + UP",
    hl.dsp.focus({ direction = "up" }))

hl.bind(mainMod .. " + DOWN",
    hl.dsp.focus({ direction = "down" }))

-- ==========================================
-- MOVE WINDOWS
-- ==========================================

hl.bind(mainMod .. " + SHIFT + LEFT",
    hl.dsp.window.move({ direction = "left" }))

hl.bind(mainMod .. " + SHIFT + RIGHT",
    hl.dsp.window.move({ direction = "right" }))

hl.bind(mainMod .. " + SHIFT + UP",
    hl.dsp.window.move({ direction = "up" }))

hl.bind(mainMod .. " + SHIFT + DOWN",
    hl.dsp.window.move({ direction = "down" }))

-- ==========================================
-- WORKSPACES - FRENCH AZERTY
-- ==========================================

local workspaces = {
    { key = "ampersand",  id = 1 }, -- &
    { key = "eacute",     id = 2 }, -- é
    { key = "quotedbl",   id = 3 }, -- "
    { key = "apostrophe", id = 4 }, -- '
    { key = "parenleft",  id = 5 }, -- (
}

for _, ws in ipairs(workspaces) do

    -- Switch workspace
    hl.bind(mainMod .. " + " .. ws.key,
        hl.dsp.focus({ workspace = ws.id }))

    -- Move active window to workspace
    hl.bind(mainMod .. " + SHIFT + " .. ws.key,
        hl.dsp.window.move({
            workspace = ws.id,
            follow = true,
        }))
end

-- ==========================================
-- MOUSE WINDOW MANAGEMENT
-- ==========================================

hl.bind(mainMod .. " + mouse:272",
    hl.dsp.window.drag(), { mouse = true })

hl.bind(mainMod .. " + mouse:273",
    hl.dsp.window.resize(), { mouse = true })

-- ==========================================
-- SCREENSHOTS
-- ==========================================

hl.bind("PRINT",
    hl.dsp.exec_cmd(
        'mkdir -p "$HOME/Pictures" && grim -g "$(slurp)" "$HOME/Pictures/screenshot.png"'
    ))

-- ==========================================
-- MULTIMEDIA / MSI
-- ==========================================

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


hl.bind(mainMod .. "+ B", hl.dsp.exec_cmd("zen-browser"))
hl.bind(mainMod .. "+ SHIFT + D", hl.dsp.exec_cmd("discord"))
-- Lock screen
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
