hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

local terminal = "alacritty"
local fileManager = "nautilus"
local menu = "pkill -x fuzzel || fuzzel"

hl.on("hyprland.start", function ()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("swayosd-server")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("otd-daemon")
end)

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "gtk3")

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,

        border_size = 2,

        col = {
            active_border   = "rgba(ffffff12)",
            inactive_border = "rgba(ffffff12)",
        },

        resize_on_border = false,

        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 15,
        rounding_power = 2,

        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            range        = 20,
            render_power = 3,
            color          = 0x26000000,
            color_inactive = 0x08000006,
        },

        blur = {
            enabled   = true,
            size      = 8,
            passes    = 2,
            vibrancy   = 0,
            brightness = 0.6,
        },
    },

    animations = {
        enabled = true,
    },
})

hl.curve("easeOutQuint",   { type = "bezier", points = { {0.23, 1},    {0.32, 1}    } })
hl.curve("easeInOutCubic", { type = "bezier", points = { {0.65, 0.05}, {0.36, 1}    } })
hl.curve("linear",         { type = "bezier", points = { {0, 0},       {1, 1}       } })
hl.curve("almostLinear",   { type = "bezier", points = { {0.5, 0.5},   {0.75, 1}    } })
hl.curve("quick",          { type = "bezier", points = { {0.15, 0},    {0.1, 1}     } })

hl.curve("easy",           { type = "spring", mass = 1, stiffness = 238.1191, damping = 24.21279333 })

hl.animation({ leaf = "global",        enabled = true,  speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true,  speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true,  speed = 2,    bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true,  speed = 1.5,  bezier = "easeOutQuint", style = "popin 90%" })
hl.animation({ leaf = "windowsOut",    enabled = true,  speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true,  speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true,  speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true,  speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "fadeSwitch",    enabled = false })
hl.animation({ leaf = "layers",        enabled = true,  speed = 1.5,  bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true,  speed = 1.5,  bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true,  speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true,  speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true,  speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = false })
hl.animation({ leaf = "zoomFactor",    enabled = true,  speed = 7,    bezier = "quick" })

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
    },
})

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true,
    },
})

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0,

        touchpad = {
            natural_scroll = false,
            clickfinger_behavior = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})

local mainMod = "SUPER"

hl.bind("CTRL + ALT + T", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd("pkill -x wlogout || wlogout -b 5 -c 12 -L 586 -R 586 -T 465 -B 465"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + CTRL + V", hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu --with-nth 2 --override=main.hide-before-typing=no | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())

local function showFocus()
    hl.config({
        general    = { col = { active_border = "rgb(ffffff)" } },
        decoration = { dim_inactive = true, dim_strength = 0.3 },
    })
end
local function hideFocus()
    hl.config({
        general    = { col = { active_border = "rgba(ffffff12)" } },
        decoration = { dim_inactive = false },
    })
end

for direction, short in pairs({ left = "l", right = "r", up = "u", down = "d" }) do
    hl.bind(mainMod .. " + " .. direction, function()
        showFocus()
        hl.dispatch(hl.dsp.window.move({ direction = short }))
    end)
end

for direction, offset in pairs({ left = "r-1", right = "r+1" }) do
    hl.bind(mainMod .. " + SHIFT + " .. direction, function()
        showFocus()
        hl.dispatch(hl.dsp.window.move({ workspace = offset }))
    end)
end

local altTab = { windows = nil, index = 1, focused = nil }

local function altTabStep(direction)
    local active = hl.get_active_window()
    if not altTab.windows or not active or active.address ~= altTab.focused then
        altTab.windows = {}
        for _, w in ipairs(hl.get_windows()) do
            if w.mapped and not w.hidden then table.insert(altTab.windows, w) end
        end
        table.sort(altTab.windows, function(a, b) return a.focus_history_id < b.focus_history_id end)
        altTab.index = 1
    end
    local count = #altTab.windows
    if count < 2 then return end
    altTab.index = (altTab.index - 1 + direction) % count + 1
    altTab.focused = altTab.windows[altTab.index].address
    showFocus()
    hl.dispatch(hl.dsp.focus({ window = "address:" .. altTab.focused }))
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end

hl.bind("ALT + Tab",         function() altTabStep(1) end)
hl.bind("ALT + SHIFT + Tab", function() altTabStep(-1) end)
hl.on("input.keyboard.key", function(keycode, _, state)
    if state ~= 0 then return end
    if keycode == 64 or keycode == 108 then
        altTab.windows = nil
        hideFocus()
    elseif keycode == 133 or keycode == 134 then
        hideFocus()
    end
end)

for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, function()
        showFocus()
        hl.dispatch(hl.dsp.focus({ workspace = i }))
    end)
    hl.bind(mainMod .. " + SHIFT + " .. key, function()
        showFocus()
        hl.dispatch(hl.dsp.window.move({ workspace = i }))
    end)
end

hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind(mainMod .. " + mouse_down", function()
    showFocus()
    hl.dispatch(hl.dsp.focus({ workspace = "e+1" }))
end)
hl.bind(mainMod .. " + mouse_up", function()
    showFocus()
    hl.dispatch(hl.dsp.focus({ workspace = "e-1" }))
end)

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("swayosd-client --output-volume raise"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("swayosd-client --output-volume lower"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("swayosd-client --brightness raise"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("swayosd-client --brightness lower"),                  { locked = true, repeating = true })

hl.bind("Print",         hl.dsp.exec_cmd("hyprshot -m region -o ~/Pictures/Screenshots"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("hyprshot -m output -o ~/Pictures/Screenshots"))
hl.bind("ALT + Print",   hl.dsp.exec_cmd("hyprshot -m window -o ~/Pictures/Screenshots"))

hl.bind("switch:on:Lid Switch", function()
    if #hl.get_monitors() > 1 then
        hl.monitor({ output = "eDP-1", disabled = true })
    end
end, { locked = true })
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd("hyprctl reload"), { locked = true })

hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

local suppressMaximizeRule = hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name   = "float-bar-tui",
    match  = { class = "bar\\..*" },
    float  = true,
    center = true,
    size   = "875 600",
})

hl.window_rule({
    name  = "size-bar-calendar",
    match = { class = "^bar\\.bar-calendar$" },
    size  = "690 226",
})

hl.layer_rule({
    name         = "waybar-blur",
    match        = { namespace = "^waybar$" },
    blur         = true,
    ignore_alpha = 0.2,
})

hl.layer_rule({
    name         = "notifications-blur",
    match        = { namespace = "^notifications$" },
    blur         = true,
    ignore_alpha = 0.2,
})

hl.layer_rule({
    name  = "shutdown-blur",
    match = { namespace = "^hyprshutdown$" },
    blur  = true,
})

hl.layer_rule({
    name  = "logout-blur",
    match = { namespace = "^logout_dialog$" },
    blur  = true,
})

hl.layer_rule({
    name         = "launcher-blur",
    match        = { namespace = "^launcher$" },
    blur         = true,
    ignore_alpha = 0.2,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})
