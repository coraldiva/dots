-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/Configuring/Start/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")


------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
    output   = "eDP-1",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
    bitdepth = 8,
})



-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
hl.on("hyprland.start", function ()
  -- hl.exec_cmd(terminal)
  -- hl.exec_cmd(lockscreen)
  -- hl.exec_cmd("nm-applet")
  -- hl.exec_cmd("mako")
  hl.exec_cmd("hypridle")
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("qs")
  hl.exec_cmd("fcitx5 -d")
  hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Environment-variables/

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
-- hl.env("XCURSOR_THEME", "macOS")
hl.env("MOZ_ENABLE_WAYLAND", "1")
-- hl.env("HYPRCURSOR_THEME", "macOS")


-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/Configuring/Basics/Variables/
hl.config({
    general = {
        gaps_in  = 2,
        gaps_out = 2,
        gaps_workspaces = 50,

        border_size = 2,
        -- border_size = 0,

        col = {
            -- active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
            active_border   = { colors = { "#d20f39", }, angle = 45 },
            -- active_border   = { colors = { "#d20f39", "#fe640b", "#e5c890", "#40a02b", "#179299", "#04a5e5", "#8839ef", }, angle = 45 },
            inactive_border = "rgba(595959aa)",
			-- inactive_border = "#c6d0f5",
			-- nogroup_border_active = "0x66ee1111",
			-- nogroup_border = "0x66333333",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = false,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = true, -- This just allows the `immediate` window rule to work

        snap = {
            enabled = true,
            window_gap = 4,
            monitor_gap = 5,
            respect_gaps = true
        },
        -- layout = "dwindle",
		layout = "scrolling",
    },

    decoration = {
        rounding       = 9,
        rounding_power = 2,
        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,
        -- active_opacity   = 0.90,
        -- inactive_opacity = 0.93,

        shadow = {
            enabled      = true,
            -- range        = 4,
            -- render_power = 3,
            -- color        = 0xee1a1a1a,

            range = 8,
            offset = {0, 2},
            render_power = 4,
            color = "rgba(595959aa)",
            -- color = "rgba(00000020)",
        },
        -- Dim
        dim_inactive = true,
        dim_strength = 0.05,
        dim_special = 0.2,

        blur = {
            enabled   = false,
            size      = 3,
            passes    = 4,
            -- ignore_opacity = true,
            -- xray = true
        },
    },

    animations = {
        enabled = true,
    },
    group = {
        merge_groups_on_drag = false,
        auto_group = true,
        drag_into_group = 2,
        col = {
            border_active = "#04a5e5",
            border_inactive = "#1e1e2e",
            border_locked_active = "#fe640b",
            border_locked_inactive = "#cad3f5",
        },
        groupbar = {
            font_family = "Fira Code Nerd Font",
            font_size = 11,
            text_color = "#eff1f5",
            height = 12,
            gaps_in = 1,
            gaps_out = 1,
            keep_upper_gap = true,
            indicator_gap = 0,
            indicator_height = 0,
            gradients = true,
            scrolling = true,
            rounding = 9,
            gradient_rounding = 9,
            blur = true,
            col = {
                active = "#45475a",
                inactive = "#16161D",
                locked_active = "#45475a",
                locked_inactive = "#1e1e2e",
            },
        },
    },

    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
        vrr = 0,
        mouse_move_enables_dpms = true,
        key_press_enables_dpms = true,
        animate_manual_resizes = false,
        animate_mouse_windowdragging = false,
        enable_swallow = false,
        swallow_regex = "(foot|kitty|ghostty|Alacritty)",
        on_focus_under_fullscreen = 2,
        allow_session_lock_restore = true,
        session_lock_xray = true,
        initial_workspace_tracking = false,
        focus_on_activate = true
    },

    binds = {
        scroll_event_delay = 0,
        hide_special_on_workspace_change = true
    },

    cursor = {
        zoom_factor = 1,
        zoom_rigid = false,
        zoom_disable_aa = true,
        hotspot_padding = 1
    },

    xwayland = {
        force_zero_scaling = true
    },
    ecosystem = {
        -- no_donation_nag = true
    }

})




--------------------------------------------------------------------------------
-- Animation Curves (Bezier)
--------------------------------------------------------------------------------
hl.curve("wind", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })
hl.curve("winIn", { type = "bezier", points = { {0.1, 1.1}, {0.1, 1.1} } })
hl.curve("winOut", { type = "bezier", points = { {0.3, -0.3}, {0, 1} } })
hl.curve("liner", { type = "bezier", points = { {1, 1}, {1, 1} } })

--------------------------------------------------------------------------------
-- Animation Rules
--------------------------------------------------------------------------------
hl.animation({ leaf = "windows", enabled = true, speed = 6, bezier = "wind", style = "slide" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 6, bezier = "winIn", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "winOut", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "wind", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 1, bezier = "liner" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 30, bezier = "liner", style = "loop" })
hl.animation({ leaf = "fade", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "wind", style = "slidevert" })




-- Ref https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/Configuring/Layouts/Dwindle-Layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
        -- use_active_for_splits = false,
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Master-Layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
        column_width = 0.5,
        -- direction = "left",
		focus_fit_method = 1,
		wrap_swapcol = false,
        explicit_column_widths = "0.5, 0.667, 1.0",
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
		-- background_color = "rgba(121318FF)",
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 2,

        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
    name        = "asce1200:00-04f3:32e2-touchpad",
    -- sensitivity = -0.5,
	enabled = 0;
})

---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "kitty -d ~"
-- local terminal    = "ghostty"
local fileManager = "kitty -e yazi"
local menu        = "qs ipc call launcher toggle"
local browser	  = "firefox"
local lockscreen  = "~/.local/share/quickshell-lockscreen/lock.sh"
-- local overview	  = "rofi -show window"
local idle	      = "qs ipc call idle toggle"

---------------------
---- KEYBINDINGS ----
---------------------
hl.bind("ALT + TAB", hl.dsp.exec_cmd("qs ipc call switcher toggle"))

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(idle))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
-- hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(overview))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("qs ipc call wallpaper toggle"))
hl.bind(mainMod .. "+ semicolon", hl.dsp.exec_cmd(menu))
-- hl.bind(mainMod .. " + grave", hl.dsp.exec_cmd(emoji))

--restart the fixct5
hl.bind("CTRL + SHIFT + SPACE", hl.dsp.exec_cmd("pkill fcitx5 || fcitx5"))

-- hl.bind("CTRL + q", hl.dsp.exec_cmd("pkill qs || qs"))
--close notifications
hl.bind(mainMod .. "+ D", hl.dsp.exec_cmd("qs ipc call notifications dismiss_all"))
hl.bind(mainMod .. "+ SHIFT + D", hl.dsp.exec_cmd("qs ipc call notifications dnd_toggle"))



hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("qs ipc call clipboard toggle"))
-- hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("rofi -modi clipboard:~/.config/rofi/cliphist-rofi-img -show clipboard -show-icons"))
-- hl.bind(mainMod .. " + Y", hl.dsp.exec_cmd("rofi -theme-str 'element-icon { size: 32px; }' -modi clipboard:~/.config/rofi/cliphist-rofi-img -show clipboard -show-icons"))


-- hl.bind("F6", hl.dsp.exec_cmd('grim -g "$(slurp -o -c "#ff0000ff")" -t ppm - | satty --filename - --fullscreen --output-filename ~/Pictures/Screenshots/satty-$(date "+%Y%m%d-%H:%M:%S").png'))
hl.bind("F6", hl.dsp.exec_cmd([[grim -g "$(slurp -o -c "#ff0000ff")" - | tee ~/Pictures/Screenshots/satty-$(date "+%Y%m%d-%H:%M:%S").png | wl-copy]]))


hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
-- hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind("SUPER + F", function ()
    local layouts     = { "scrolling", "monocle" }
    -- local layouts     = { "monocle" }
    local workspace   = hl.get_active_workspace()
    local next_layout = "monocle"

    if not workspace then
        return
    end

    for i = 1, #layouts do
        if layouts[i] == workspace.tiled_layout then
            local next_layout_idx = (i % #layouts) + 1
            next_layout = layouts[next_layout_idx]
            break
        end
    end

    hl.workspace_rule({ workspace = workspace.name, layout = next_layout })
end)


-- Cycle layout for current workspace
hl.bind("ALT + SUPER + 1", function ()
    local layouts     = { "dwindle" }
    -- local layouts     = { "scrolling", "dwindle", "master", "monocle" }
    local workspace   = hl.get_active_workspace()
    local next_layout = "dwindle"

    if not workspace then
        return
    end

    for i = 1, #layouts do
        if layouts[i] == workspace.tiled_layout then
            local next_layout_idx = (i % #layouts) + 1
            next_layout = layouts[next_layout_idx]
            break
        end
    end

    hl.workspace_rule({ workspace = workspace.name, layout = next_layout })
end)

hl.bind("ALT + SUPER + 2", function ()
    -- local layouts     = { "scrolling", "dwindle" }
    local layouts     = { "scrolling" }
    local workspace   = hl.get_active_workspace()
    local next_layout = "scrolling"

    if not workspace then
        return
    end

    for i = 1, #layouts do
        if layouts[i] == workspace.tiled_layout then
            local next_layout_idx = (i % #layouts) + 1
            next_layout = layouts[next_layout_idx]
            break
        end
    end

    hl.workspace_rule({ workspace = workspace.name, layout = next_layout })
end)


hl.bind("ALT + SUPER + 3", function ()
    -- local layouts     = { "scrolling", "dwindle" }
    local layouts     = { "master" }
    local workspace   = hl.get_active_workspace()
    local next_layout = "master"

    if not workspace then
        return
    end

    for i = 1, #layouts do
        if layouts[i] == workspace.tiled_layout then
            local next_layout_idx = (i % #layouts) + 1
            next_layout = layouts[next_layout_idx]
            break
        end
    end

    hl.workspace_rule({ workspace = workspace.name, layout = next_layout })
end)




hl.bind("SUPER + R", hl.dsp.submap("resize"))
hl.define_submap("resize", function()
	hl.bind("L", hl.dsp.window.resize({ x = 40, y = 0, relative = true }), { repeating = true })
	hl.bind("H", hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { repeating = true })
	hl.bind("K", hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { repeating = true })
	hl.bind("J", hl.dsp.window.resize({ x = 0, y = 40, relative = true }), { repeating = true })
	hl.bind("escape", hl.dsp.submap("reset"))
	hl.bind("Return", hl.dsp.submap("reset"))
end)

-- Move focus with mainMod + arrow keys
-- hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
-- hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
-- hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
-- hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + H",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J",  hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + CTRL + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + J", hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.swap({ direction = "l"}))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "d" }))



---------------------------------------
---Use this one to bind different actions to the same key binding based on current layout:
local function layout_bind(bind_table)
    return function ()
        local workspace = hl.get_active_special_workspace() or
                          hl.get_active_workspace()

        if not workspace then
            return
        end

        local layout = workspace.tiled_layout
        if bind_table[layout] then
            hl.dispatch(bind_table[layout])
        end
    end
end

hl.bind(mainMod .. " + minus", layout_bind({
    scrolling = hl.dsp.layout("colresize -conf"),  -- Scrolling: swap column with left one
    dwindle   = hl.dsp.layout("splitratio -0.2"),  -- Dwindle: swap window split 
    master   = hl.dsp.layout("mfact -0.2"), -- Dwindle: toggle window split 
}))

hl.bind(mainMod .. " + equal", layout_bind({
    scrolling = hl.dsp.layout("colresize +conf"),   -- Scrolling: swap column with right one
    dwindle   = hl.dsp.layout("splitratio +0.2"), -- Dwindle: toggle window split 
    master   = hl.dsp.layout("mfact +0.2"),
}))


hl.bind(mainMod .. " + left", layout_bind({
    scrolling = hl.dsp.layout("consume_or_expel prev"),   -- Scrolling: swap column with right one
    dwindle   = hl.dsp.layout("preselect left"), -- Dwindle: toggle window split 
    master   = hl.dsp.layout("orientationleft"), -- Dwindle: toggle window split 
}))

hl.bind(mainMod .. " + right", layout_bind({
    scrolling = hl.dsp.layout("consume_or_expel next"),   -- Scrolling: swap column with right one
    dwindle   = hl.dsp.layout("preselect right"), -- Dwindle: toggle window split 
    master   = hl.dsp.layout("orientationright"), -- Dwindle: toggle window split 
}))


hl.bind(mainMod .. " + down", layout_bind({
    scrolling = hl.dsp.layout("consume"),   -- Scrolling: swap column with right one
    dwindle   = hl.dsp.layout("preselect bottom"), -- Dwindle: toggle window split 
    master   = hl.dsp.layout("orientationbottom"), -- Dwindle: toggle window split 
}))

hl.bind(mainMod .. " + up", layout_bind({
    scrolling = hl.dsp.layout("expel"),   -- Scrolling: swap column with right one
    dwindle   = hl.dsp.layout("preselect top"), -- Dwindle: toggle window split 
    master   = hl.dsp.layout("orientationtop"), -- Dwindle: toggle window split 
}))


hl.bind(mainMod .. " + bracketright", layout_bind({
    scrolling = hl.dsp.layout("move +col"),   -- Scrolling: swap column with right one
    dwindle   = hl.dsp.layout("rotatesplit"), -- Dwindle: toggle window split 
    master   = hl.dsp.layout("addmaster"), -- Dwindle: toggle window split 
    monocle   = hl.dsp.layout("cyclenext"), -- Dwindle: toggle window split 
}))

hl.bind(mainMod .. " + bracketleft", layout_bind({
    scrolling = hl.dsp.layout("move -col"),   -- Scrolling: swap column with right one
    dwindle   = hl.dsp.layout("togglesplit"), -- Dwindle: toggle window split 
    master   = hl.dsp.layout("removemaster"), -- Dwindle: toggle window split 
    monocle   = hl.dsp.layout("cycleprev"), -- Dwindle: toggle window split 
}))


hl.bind(mainMod .. " + backslash", layout_bind({
    scrolling = hl.dsp.layout("promote"),   -- Scrolling: swap column with right one
    dwindle   = hl.dsp.layout("movetoroot active unstable"), -- Dwindle: toggle window split 
    master   = hl.dsp.layout("swapwithmaster"), -- Dwindle: toggle window split 
}))


-------------------------------------------------------------
hl.bind("SUPER + g", hl.dsp.group.toggle())
hl.bind("SUPER + ALT + g", hl.dsp.group.lock())
hl.bind("SUPER + ALT + bracketleft", hl.dsp.group.next())
hl.bind("SUPER + ALT + bracketright", hl.dsp.group.prev())
hl.bind("SUPER + ALT + h", hl.dsp.window.move({ direction = "l", group_aware = true }))
hl.bind("SUPER + ALT + l", hl.dsp.window.move({ direction = "r", group_aware = true }))
hl.bind("SUPER + ALT + k", hl.dsp.window.move({ direction = "u", group_aware = true }))
hl.bind("SUPER + ALT + j", hl.dsp.window.move({ direction = "d", group_aware = true }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end


for i = 1, 2 do
    local keys = { "p", "n" }
    local prefix = { "r-", "r+" }
    local descdir = { "left", "right" }
    hl.bind("SUPER + " .. keys[i], hl.dsp.focus({ workspace = prefix[i] .. "1" }), {description = "Workspace: Focus " .. descdir[i]})
end
for i = 1, 2 do
    local keys = { "p", "n" }
    local prefix = { "m-", "m+" }
    hl.bind("CTRL + SUPER + " .. keys[i], hl.dsp.focus({ workspace = prefix[i] .. "1" }))
end


-- hl.bind("ALT + TAB", hl.dsp.window.cycle_next())
-- hl.bind(mainMod .. "+ TAB", hl.dsp.window.cycle_next())
--switch float and tiled window
hl.bind(mainMod .. "+ V", hl.dsp.window.float({ action = "toggle" }))





-- Minimize windows using special workspaces 
hl.bind("SUPER + M", function ()
    hl.dispatch(hl.dsp.workspace.toggle_special("minimize"))
    hl.dispatch(hl.dsp.window.move({workspace = "+0"}))
    hl.dispatch(hl.dsp.workspace.toggle_special("minimize"))
    hl.dispatch(hl.dsp.window.move({workspace = "special:minimize"}))
    hl.dispatch(hl.dsp.workspace.toggle_special("minimize"))
end)

hl.bind("SUPER + F1", function ()
    local game_mode = (hl.get_config("animations.enabled") == false)

    if game_mode then
        hl.exec_cmd("hyprctl reload")
        return
    end
    hl.config({
        general = {
            gaps_in = 0, gaps_out = 0, -- Disable gaps  
            border_size = 0,
        },

        animations = {
            enabled = false, -- Disable animations
        },
        -- Disable blur, shadow and window rounding
        decoration = {
            shadow = { enabled = false },
            blur = { enabled = false },
            rounding = 0,
			active_opacity   = 1.0,
        	inactive_opacity = 1.0,
        }
    })
end)


-- hl.bind(mainMod .. " + G", hl.dsp.layout("fit_into_view"))

-- hl.bind(mainMod .. " + period", hl.dsp.layout("swapcol r"))
-- hl.bind(mainMod .. " + comma", hl.dsp.layout("swapcol l"))
-- hl.bind(mainMod .. " + bracketleft", hl.dsp.layout("consume_or_expel prev"))
-- hl.bind(mainMod .. " + bracketright", hl.dsp.layout("consume_or_expel next"))
-- hl.bind(mainMod .. " + slash", hl.dsp.layout("promote"))
-- hl.bind(mainMod .. " + semicolon", hl.dsp.layout("consume"))
-- hl.bind(mainMod .. " + apostrophe", hl.dsp.layout("expel"))
-- hl.bind(mainMod .. " + minus", hl.dsp.layout("colresize -conf"))
-- hl.bind(mainMod .. " + equal", hl.dsp.layout("colresize +conf"))
-- hl.bind(mainMod .. " + H", hl.dsp.layout("move -col"))
-- hl.bind(mainMod .. " + L", hl.dsp.layout("move +col"))





-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })


-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })


hl.bind("SUPER + escape", hl.dsp.submap("logout"))

hl.on("keybinds.submap", function(name)
	if name == "logout" then
		hl.notification.create({
			text = "c - reload\ne - exit\nr - reboot\ns - suspend\nS - poweroff\nl - lock",
			duration = 4500,
			color = "#d20f39",
			font_size = 18,
		})
	end
end)

hl.define_submap("logout", function()
	hl.bind("C", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
		hl.dispatch(hl.dsp.exec_cmd("hyprctl reload"))
	end)
	hl.bind("E", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
		hl.dispatch(hl.dsp.exit())
	end)
	hl.bind("S", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
		hl.dispatch(hl.dsp.exec_cmd("systemctl suspend"))
	end)
	hl.bind("R", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
		hl.dispatch(hl.dsp.exec_cmd("systemctl reboot"))
	end)
	hl.bind("SHIFT + S", function()
		hl.dispatch(hl.dsp.submap("reset"))
		hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
		hl.dispatch(hl.dsp.exec_cmd("systemctl poweroff -i"))
	end)
	hl.bind("L", function()
		hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
		hl.dispatch(hl.dsp.exec_cmd(lockscreen))
		hl.dispatch(hl.dsp.submap("reset"))
	end)
	hl.bind("escape", function()
		hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
		hl.dispatch(hl.dsp.submap("reset"))
	end)
	hl.bind("Return", function()
		hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
		hl.dispatch(hl.dsp.submap("reset"))
	end)
end)

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(true)



hl.window_rule({
    -- Fix some dragging issues with XWayland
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

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule 
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },
    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
	match = { class = "firefox" },
	no_blur = true,
    animation = "popin",
	opacity = "1.0 override 1.0 override 1 override",
})

hl.window_rule({
	match = { class = "kitty" },
	no_blur = true,
	opacity = "1.0 override 1.0 override 1 override",
})

hl.layer_rule({
	match      = { namespace = "quickshell" },
	blur       = true,
    -- dim_around =  false,
    ignore_alpha = 0.5,
    -- xray       = true,
    -- animation = "popin",
})

hl.window_rule({
	match     = { class = "imv" },
    float     = true,
    animation = "popin",
    move      = {200, 150},
	opacity   = "1.0 override 1.0 override 1 override",
})


--
-- hl.layer_rule({
--     match        = { namespace = "rofi" },
--     no_anim      = true,
-- })
--
-- hl.window_rule({
-- 	match     = { class = "com.gabm.satty" },
--     float     = true,
--     animation = "popin",
--     -- Explicit specification: Place it at the bottom right corner of the screen, leaving a 20px margin.
--     move      = { "monitor_w - window_w - 20", "monitor_h - window_h - 20" },
--     -- move      = { "cursor_x-(window_w*0.5)", "cursor_y-(window_h*0.5)" },
--     -- Follow the mouse, Use the min() expression to limit the window within the screen range.
--     -- move      = { "min(cursor_x, monitor_w-window_w)", "min(cursor_y, monitor_h-window_h)" },
--     size      = { "400", "400" },
-- 	opacity   = "1.0 override 1.0 override 1 override",
-- })
--
-- hl.layer_rule({
--     match        = { namespace = "rofi" },
--     no_anim      = true,
-- })
--
--
-- hl.layer_rule({
--     match        = { namespace = "notifications" },
--     animation    = "popin",
--   -- ignore_alpha = 0.1,
-- })


