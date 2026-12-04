-- Converted from the supplied hyprland.conf to native Hyprland Lua.
-- Target: Hyprland 0.55+ (Lua configuration API).
-- Review hardware-specific monitor settings and custom commands before use.

----------------
-- MONITORS
----------------
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
    transform = 0,
})

----------------
-- PROGRAMS
----------------
local terminal = "alacritty"
local fileManager = "pcmanfm"
local menu = "dmenu_run -l 30 -i"
local mainMod = "SUPER"

----------------
-- ENVIRONMENT
----------------
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "24")

----------------
-- LOOK AND FEEL
----------------
hl.config({
    cursor = {
        no_warps = true,
    },
    general = {
        gaps_in = 1,
        gaps_out = 0,
        border_size = 0,
        col = {
            active_border = {
                colors = { "rgba(888888aa)", "rgba(595959aa)" },
                angle = 45,
            },
            inactive_border = "rgba(595959aa)",
        },
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },
    decoration = {
        rounding = 0,
        rounding_power = 1,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = 0xee1a1a1a,
        },
        blur = {
            enabled = false,
            size = 3,
            passes = 10,
            vibrancy = 0.1696,
        },
    },
    animations = {
        enabled = true,
    },
    master = {
        new_status = "master",
    },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = false,
    },
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "caps:swapescape",
        kb_rules = "",
        repeat_rate = 60,
        repeat_delay = 300,
        follow_mouse = 1,
        sensitivity = 0,
        touchpad = {
            natural_scroll = false,
        },
    },
})

----------------
-- ANIMATIONS
----------------
hl.curve("easeOutQuint", {
    type = "bezier",
    points = { { 0.23, 1 }, { 0.32, 1 } },
})
hl.curve("easeInOutCubic", {
    type = "bezier",
    points = { { 0.65, 0.05 }, { 0.36, 1 } },
})
hl.curve("linear", {
    type = "bezier",
    points = { { 0, 0 }, { 1, 1 } },
})
hl.curve("almostLinear", {
    type = "bezier",
    points = { { 0.5, 0.5 }, { 0.75, 1 } },
})
hl.curve("quick", {
    type = "bezier",
    points = { { 0.15, 0 }, { 0.1, 1 } },
})

hl.animation({ leaf = "global",        enabled = true, speed = 5,    bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 2.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 2.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 2.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 0.69, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 0.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 0.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 1.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 1.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 2,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 0.7,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 0.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 0.69, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 0.94, bezier = "almostLinear", style = "slide" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 0.81, bezier = "almostLinear", style = "slide" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.0,  bezier = "almostLinear", style = "slide" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 4,    bezier = "quick" })

----------------
-- INPUT / DEVICES
----------------
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})

----------------
-- WINDOW RULES
----------------
hl.window_rule({
    name = "swayimg",
    match = { class = "^(swayimg)$" },
    float = true,
})

hl.window_rule({
    name = "floating-tooltip",
    match = { class = "^(floating_tooltip)$" },
    size = "1000 1000",
    float = true,
})

hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name = "xwayland-drag-fix",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

----------------
-- KEYBINDINGS
----------------
-- Applications and custom scripts
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(terminal .. ' --class "floating_tooltip" -e d'))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(terminal .. ' --class "floating_tooltip"'))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(terminal .. " -e pickup -l"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("switchsong"))
hl.bind(mainMod .. " + ALT + P", hl.dsp.exec_cmd("control-mpris"))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("cat .common_commands | dmenu -l 30 -i | bash"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("change-background"))
hl.bind(mainMod .. " + CTRL + W", hl.dsp.exec_cmd('firefox -P Whatsapp'))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("killall -SIGUSR1 waybar"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("firefox -P Personal"))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("firefox -P External"))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("change_theme"))
hl.bind(mainMod .. " + ALT + M", hl.dsp.exec_cmd("firefox -P Manga"))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd('swayimg $HOME/Pictures/Screenshots -g'))
hl.bind(mainMod .. " + ALT + Q", hl.dsp.exit())
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pseudo())

-- Screenshots
hl.bind(mainMod .. " + PRINT", hl.dsp.exec_cmd("hyprshot -m window --output-folder $HOME/Pictures/Screenshots"))
hl.bind("PRINT", hl.dsp.exec_cmd("hyprshot -m output --output-folder $HOME/Pictures/Screenshots"))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("hyprshot -m region --clipboard"))

-- Focus and resize
hl.bind(mainMod .. " + LEFT",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + RIGHT", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + UP",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + DOWN",  hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + H", hl.dsp.window.resize({ x = -10, y = 0 }))
hl.bind(mainMod .. " + L", hl.dsp.window.resize({ x = 10, y = 0 }))
hl.bind(mainMod .. " + J", hl.dsp.window.resize({ x = 0, y = 10 }))
hl.bind(mainMod .. " + K", hl.dsp.window.resize({ x = 0, y = -10 }))

-- Workspaces
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + TAB", hl.dsp.focus({ workspace = "previous" }))
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Mouse move / resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Volume, microphone and brightness keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Media keys (playerctl)
hl.bind(mainMod .. " + SHIFT + RIGHT", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind(mainMod .. " + SHIFT + DOWN", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind(mainMod .. " + SHIFT + UP", hl.dsp.exec_cmd("focus-mpris"), { locked = true })
hl.bind(mainMod .. " + SHIFT + LEFT", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

----------------
-- AUTOSTART
----------------
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("fnott")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("hyprctl keyword monitor DP-2,preferred,auto,1,transform,3")
    hl.exec_cmd("node ~/Notes/server.js")
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("change-background")
    hl.exec_cmd("hypridle")
end)
