require("conf.env")
require("conf.monitors")
require("conf.binds")
require("conf.workspaces")
require("conf.looks")
require("conf.programs")
require("conf.animation")

-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("hyprpaper")
end)