-- Everything that is not a keybind: monitor, autostart, environment, look,
-- animations, layouts, misc settings and input.

-- Monitor setup. "maxwidth" picks the panel's widest mode, which is the
-- 2560x1600@165Hz one; position, scale and bitdepth stay at their defaults.
hl.monitor({
  output = "eDP-1",
  mode   = "maxwidth", -- set fresh rates to 165Hz
})

-- Started once when Hyprland comes up.
hl.on("hyprland.start", function()
  -- hl.exec_cmd("hypridle")
  -- hl.exec_cmd("awww-daemon")
  hl.exec_cmd("noctalia")
  hl.exec_cmd("fcitx5 -d")
  -- hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  -- for xdg-desktop-portal-gtk xdg-desktop-portal-hyprland work
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")
end)

-- Environment for the session.
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
  general = {
    gaps_in         = 2,
    gaps_out        = 2,
    gaps_workspaces = 50,

    -- border          = 2,
    border_size     = 2,

    col             = {
      active_border   = { colors = { "#04a5e5", }, angle = 45 },
      inactive_border = "rgba(595959aa)",
    },

    allow_tearing   = true,

    snap            = {
      enabled      = true,
      window_gap   = 4,
      monitor_gap  = 5,
      respect_gaps = true
    },

    layout          = "scrolling",
  },

  decoration = {
    rounding = 8,
    shadow = {
      enabled = true,
      range = 3,
      render_power = 4,
      color = 0xee1a1a1a,
    },
    dim_inactive = true,
    dim_strength = 0.05,

    blur = {
      size           = 14,
      passes         = 3,
      brightness     = 1.15,  -- lift the samples above their source
      contrast       = 0.92,  -- flatten them, so busy backgrounds calm down
      vibrancy       = 0.18,  -- put some colour back after the flattening
      noise          = 0.015, -- the faint grain real frosted glass has
      ignore_opacity = false,
    },
  },

  misc = {
    disable_hyprland_logo      = true,
    disable_splash_rendering   = true,
    mouse_move_enables_dpms    = true,
    key_press_enables_dpms     = true,
    allow_session_lock_restore = true,
    session_lock_xray          = true,
    initial_workspace_tracking = false,
    focus_on_activate          = true,
  },

  binds = {
    scroll_event_delay               = 0,
    hide_special_on_workspace_change = true
  },

  cursor = {
    zoom_disable_aa = true,
    hotspot_padding = 1
  },

  xwayland = {
    force_zero_scaling = true
  }
})


-- Input: mouse, touchpad, gestures.
hl.config({
  input = {
    follow_mouse = 2,

    touchpad = {
      natural_scroll = true,
    },
  },
})

hl.gesture({
  fingers   = 3,
  direction = "horizontal",
  action    = "workspace"
})

hl.device({
  -- disable the internal touchpad
  name    = "asce1200:00-04f3:32e2-touchpad",

  enabled = false,
})


-- Layouts: dwindle, master and scrolling.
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
    wrap_swapcol           = false,
    explicit_column_widths = "0.5, 0.667, 1.0",
  },
})


-- workspace operating
for i = 1, 10 do
  local key = i % 10
  hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

for i = 1, 2 do
  local keys   = { "p", "n" }
  local prefix = { "m-", "m+" }
  hl.bind("SUPER + " .. keys[i], hl.dsp.focus({ workspace = prefix[i] .. "1" }))
end

-- Launching things: terminal, browser, file manager, menu, the shell's own
-- panels and screenshot.
hl.bind("SUPER + T", hl.dsp.exec_cmd("ghostty"))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"))
hl.bind("SUPER + alt + B", hl.dsp.exec_cmd("ladybird"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("thunar"))
hl.bind("CTRL + SHIFT + SPACE", hl.dsp.exec_cmd("pkill fcitx5 || fcitx5"))

hl.bind("super + M",
  hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
-- hl.bind("F6",
--   hl.dsp.exec_cmd(
--     [[grim -g "$(slurp -d -o -c "#ff0000ff")" - | tee ~/Pictures/Screenshots/catch-$(date "+%Y%m%d-%H:%M:%S").png | wl-copy]]))





-- hl.workspace_rule({ workspace = "1", monitor = "DP-1", persistent = true, default_name = "web" })
-- hl.workspace_rule({ workspace = "2", monitor = "DP-1", persistent = true, default_name = "code" })
-- hl.workspace_rule({ workspace = "3", monitor = "DP-1", persistent = true, default_name = "chat" })
-- hl.workspace_rule({ workspace = "4", monitor = "DP-1", persistent = true, default_name = "game" })
-- hl.workspace_rule({ workspace = "5", monitor = "DP-1", persistent = true, default_name = "design" })

--Noctalia Core binds
hl.bind("SUPER + semicolon", hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind("SUPER + r", hl.dsp.exec_cmd("noctalia msg panel-toggle control-center"))
hl.bind("SUPER +comma", hl.dsp.exec_cmd("noctalia msg settings-toggle"))
hl.bind("ALT + Tab", hl.dsp.exec_cmd("noctalia msg window-switcher hold"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd("noctalia msg window-switcher hold reverse"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("noctalia msg notification-clear-active"))
hl.bind("SUPER + Y", hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("noctalia msg caffeine-toggle"))
-- hl.bind("SUPER + W", hl.dsp.exec_cmd("noctalia msg panel-toggle wallpaper"))
hl.bind("SUPER + W", hl.dsp.exec_cmd("noctalia msg wallpaper-random"))
hl.bind("SUPER + shift + W", hl.dsp.exec_cmd("noctalia msg wallpaper-set color:#ccd0da"))
hl.bind("CTRL + alt + l", hl.dsp.exec_cmd("noctalia msg session lock"))
hl.bind("F6", hl.dsp.exec_cmd("noctalia msg screenshot-region"))
hl.bind("ctrl + F6", hl.dsp.exec_cmd("noctalia msg screenshot-annotate"))
hl.bind("shift + F6", hl.dsp.exec_cmd("noctalia msg annotate"))
--Noctalia Media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("noctalia msg volume-up"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("noctalia msg volume-down"))
-- hl.bind("XF86AudioMute", hl.dsp.exec_cmd("noctalia msg volume-mute"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("noctalia msg brightness-up"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("noctalia msg brightness-down"))

-- Noctalia Settings
hl.window_rule({
  match = { class = "dev.noctalia.Noctalia" },
  float = true,
  size = "monitor_w*0.5625 monitor_h*0.85",
})
hl.layer_rule({
  name = "noctalia-no-anim",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
})
hl.layer_rule({
  name = "noctalia-blur",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  -- ignore_alpha = 0.5,
  blur = false,
  blur_popups = false,
})




-- workspace operating
for i = 1, 10 do
  local key = i % 10
  hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

for i = 1, 2 do
  local keys   = { "p", "n" }
  local prefix = { "m-", "m+" }
  hl.bind("SUPER + " .. keys[i], hl.dsp.focus({ workspace = prefix[i] .. "1" }))
end


-- Windows: focus, move, swap, the resize submap and the layout cycle.
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + SHIFT + V", hl.dsp.window.cycle_next({ floating = true }))
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
-- Cycle the tiled layout of the focused workspace. The rule selector is a
-- workspace filter, so a numbered workspace must be addressed by its number
-- ("1") and only named workspaces take the "name:" prefix; a special workspace
-- already stores "special:<name>" in its name. Passing "name:1" is parsed as
-- "name: cannot name a workspace with a number", i.e. an invalid filter, which
-- matches nothing and makes the bind silently do nothing.
local function cycle_layout(layouts, fallback)
  return function()
    local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
    if not workspace then
      return
    end

    local next_layout = fallback
    for i = 1, #layouts do
      if layouts[i] == workspace.tiled_layout then
        next_layout = layouts[(i % #layouts) + 1]
        break
      end
    end

    local selector
    if workspace.special then
      selector = tostring(workspace.name)
    elseif workspace.id then
      selector = tostring(workspace.id)
    else
      selector = "name:" .. tostring(workspace.name)
    end

    hl.workspace_rule({ workspace = selector, layout = next_layout })
  end
end

-- scrolling <-> monocle
hl.bind("SUPER + F", cycle_layout({ "scrolling", "monocle" }, "scrolling"))
-- dwindle <-> master
hl.bind("SUPER + O", cycle_layout({ "dwindle", "master" }, "dwindle"))


hl.bind("SUPER + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))

hl.bind("alt + H", hl.dsp.window.swap({ direction = "l" }))
hl.bind("alt + L", hl.dsp.window.swap({ direction = "r" }))
hl.bind("alt + K", hl.dsp.window.swap({ direction = "u" }))
hl.bind("alt + J", hl.dsp.window.swap({ direction = "d" }))

hl.bind("SUPER + ALT + h", hl.dsp.window.move({ direction = "l", group_aware = true }))
hl.bind("SUPER + ALT + l", hl.dsp.window.move({ direction = "r", group_aware = true }))
hl.bind("SUPER + ALT + k", hl.dsp.window.move({ direction = "u", group_aware = true }))
hl.bind("SUPER + ALT + j", hl.dsp.window.move({ direction = "d", group_aware = true }))

hl.bind("SUPER + CTRL + R",
  hl.dsp.submap("resize")
)
hl.on("keybinds.submap", function(name)
  if name == "resize" then
    hl.notification.create({
      text      = "Resize mode: H/J/K/L, Esc/Enter to exit",
      duration  = 2500,
      color     = "#04a5e5",
      font_size = 16,
    })
  end
end)
hl.define_submap("resize", function()
  hl.bind("L", hl.dsp.window.resize({ x = 40, y = 0, relative = true }), { repeating = true })
  hl.bind("H", hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { repeating = true })
  hl.bind("K", hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { repeating = true })
  hl.bind("J", hl.dsp.window.resize({ x = 0, y = 40, relative = true }), { repeating = true })
  hl.bind("Return", function()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
    hl.dispatch(hl.dsp.submap("reset"))
  end)
  hl.bind("escape", function()
    hl.dispatch(hl.dsp.exec_cmd("hyprctl dismissnotify"))
    hl.dispatch(hl.dsp.submap("reset"))
  end)
end)


local function layout_bind(bind_table)
  return function()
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

hl.bind("SUPER + minus", layout_bind({
  scrolling = hl.dsp.layout("colresize -conf"),
  dwindle   = hl.dsp.layout("splitratio -0.2"),
  master    = hl.dsp.layout("mfact -0.2"),
}))

hl.bind("SUPER + equal", layout_bind({
  scrolling = hl.dsp.layout("colresize +conf"),
  dwindle   = hl.dsp.layout("splitratio +0.2"),
  master    = hl.dsp.layout("mfact +0.2"),
}))

hl.bind("SUPER + bracketright", layout_bind({
  scrolling = hl.dsp.layout("move +col"),
  dwindle   = hl.dsp.layout("rotatesplit"),
  master    = hl.dsp.layout("addmaster"),
  monocle   = hl.dsp.layout("cyclenext"),
}))

hl.bind("SUPER + bracketleft", layout_bind({
  scrolling = hl.dsp.layout("move -col"),
  dwindle   = hl.dsp.layout("togglesplit"),
  master    = hl.dsp.layout("removemaster"),
  monocle   = hl.dsp.layout("cycleprev"),
}))

hl.bind("SUPER + backslash", layout_bind({
  scrolling = hl.dsp.layout("promote"),
  dwindle   = hl.dsp.layout("movetoroot active unstable"),
  master    = hl.dsp.layout("swapwithmaster"),
}))


hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
-- Media keys: volume, microphone, brightness, player control.

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })


hl.window_rule({
  name           = "suppress-maximize-events",
  match          = { class = ".*" },

  suppress_event = "maximize",
})


hl.window_rule({
  name     = "fix-xwayland-drags",
  match    = {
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
  name  = "move-hyprland-run",
  match = { class = "hyprland-run" },
  move  = "20 monitor_h-120",
  float = true,
})

hl.window_rule({
  match = { class = "^(swayimg)$" },
  float = true,
})

-- Animation curves, then the rules that use them.

-- Curves
hl.curve("emphasizedDecel", {
  type = "bezier",
  points = { { 0.05, 0.7 }, { 0.1, 1 } }
})
hl.curve("emphasizedAccel", {
  type = "bezier",
  points = { { 0.3, 0 }, { 0.8, 0.15 } }
})
hl.curve("standardDecel", {
  type = "bezier",
  points = { { 0, 0 }, { 0, 1 } }
})
hl.curve("menu_decel", {
  type = "bezier",
  points = { { 0.1, 1 }, { 0, 1 } }
})
hl.curve("menu_accel", {
  type = "bezier",
  points = { { 0.52, 0.03 }, { 0.72, 0.08 } }
})
hl.curve("stall", {
  type = "bezier",
  points = { { 1, -0.1 }, { 0.7, 0.85 } }
})
-- Configs
-- windows
hl.animation({
  leaf = "windowsIn",
  enabled = true,
  speed = 3,
  bezier = "emphasizedDecel",
  style = "popin 80%"
})
hl.animation({
  leaf = "fadeIn",
  enabled = true,
  speed = 3,
  bezier = "emphasizedDecel"
})
hl.animation({
  leaf = "windowsOut",
  enabled = true,
  speed = 2,
  bezier = "emphasizedDecel",
  style = "popin 90%"
})
hl.animation({
  leaf = "fadeOut",
  enabled = true,
  speed = 2,
  bezier = "emphasizedDecel"
})
hl.animation({
  leaf = "windowsMove",
  enabled = true,
  speed = 3,
  bezier = "emphasizedDecel",
  style = "slide"
})
hl.animation({
  leaf = "border",
  enabled = true,
  speed = 10,
  bezier = "emphasizedDecel"
})

-- layers
hl.animation({
  leaf = "layersIn",
  enabled = true,
  speed = 2.7,
  bezier = "emphasizedDecel",
  style = "popin 93%"
})
hl.animation({
  leaf = "layersOut",
  enabled = true,
  speed = 2.4,
  bezier = "menu_accel",
  style = "popin 94%"
})
-- fade
hl.animation({
  leaf = "fadeLayersIn",
  enabled = true,
  speed = 0.5,
  bezier = "menu_decel"
})
hl.animation({
  leaf = "fadeLayersOut",
  enabled = true,
  speed = 2.7,
  bezier = "stall"
})
-- workspaces
hl.animation({
  leaf = "workspaces",
  enabled = true,
  speed = 7,
  bezier = "menu_decel",
  style = "slide"
})
-- specialWorkspace
hl.animation({
  leaf = "specialWorkspaceIn",
  enabled = true,
  speed = 2.8,
  bezier = "emphasizedDecel",
  style = "slidevert"
})
hl.animation({
  leaf = "specialWorkspaceOut",
  enabled = true,
  speed = 1.2,
  bezier = "emphasizedAccel",
  style = "slidevert"
})
-- zoom
hl.animation({
  leaf = "zoomFactor",
  enabled = true,
  speed = 3,
  bezier = "standardDecel"
})
