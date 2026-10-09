-- Everything that is not a keybind: monitor, autostart, environment, look,
-- animations, layouts, misc settings and input.

-- Monitor setup. Everything is left at the panel's preferred mode.
hl.monitor({
  output   = "eDP-1",
  mode     = "preferred",
  position = "auto",
  scale    = "auto",
  bitdepth = 8,
})

-- Started once when Hyprland comes up.
hl.on("hyprland.start", function()
  hl.exec_cmd("hypridle")
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("qs")
  hl.exec_cmd("fcitx5 -d")
  hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

-- Environment for the session.
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.env("MOZ_ENABLE_WAYLAND", "1")

-- Look and feel: gaps, borders, decoration, blur is in 01-blur, group bars,
-- cursor, XWayland and misc session behaviour.
hl.config({
  general = {
    gaps_in          = 2,
    gaps_out         = 2,
    gaps_workspaces  = 50,

    border_size      = 2,

    col              = {
      active_border   = { colors = { "#d20f39", }, angle = 45 },

      inactive_border = "rgba(595959aa)",
    },

    resize_on_border = false,

    allow_tearing    = true,

    snap             = {
      enabled      = true,
      window_gap   = 4,
      monitor_gap  = 5,
      respect_gaps = true
    },

    layout           = "scrolling",
  },

  decoration = {
    rounding         = 9,
    rounding_power   = 2,

    -- active_opacity   = 0.95,
    -- inactive_opacity = 0.93,
    active_opacity   = 1.0,
    inactive_opacity = 1.0,
  },

  animations = {
    enabled = true,
  },
  group = {
    merge_groups_on_drag = false,
    auto_group           = true,
    drag_into_group      = 2,
    col                  = {
      border_active          = "#04a5e5",
      border_inactive        = "#1e1e2e",
      border_locked_active   = "#fe640b",
      border_locked_inactive = "#cad3f5",
    },
    groupbar             = {
      font_family       = "Fira Code Nerd Font",
      font_size         = 11,
      text_color        = "#eff1f5",
      height            = 12,
      gaps_in           = 1,
      gaps_out          = 1,
      keep_upper_gap    = true,
      indicator_gap     = 0,
      indicator_height  = 0,
      gradients         = true,
      scrolling         = true,
      rounding          = 9,
      gradient_rounding = 9,
      blur              = false,
      col               = {
        active          = "#45475a",
        inactive        = "#16161D",
        locked_active   = "#45475a",
        locked_inactive = "#1e1e2e",
      },
    },
  },

  misc = {
    disable_hyprland_logo        = true,
    disable_splash_rendering     = true,
    vrr                          = 0,
    mouse_move_enables_dpms      = true,
    key_press_enables_dpms       = true,
    animate_manual_resizes       = false,
    animate_mouse_windowdragging = false,
    enable_swallow               = false,
    swallow_regex                = "(foot|kitty|ghostty|Alacritty)",
    on_focus_under_fullscreen    = 2,
    allow_session_lock_restore   = true,
    session_lock_xray            = true,
    initial_workspace_tracking   = false,
    focus_on_activate            = true
  },

  binds = {
    scroll_event_delay               = 0,
    hide_special_on_workspace_change = true
  },

  cursor = {
    zoom_factor     = 1,
    zoom_rigid      = false,
    zoom_disable_aa = true,
    hotspot_padding = 1
  },

  xwayland = {
    force_zero_scaling = true
  },
  ecosystem = {
  }
})

-- Animation curves, then the rules that use them.
hl.curve("wind", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("winIn", { type = "bezier", points = { { 0.1, 1.1 }, { 0.1, 1.1 } } })
hl.curve("winOut", { type = "bezier", points = { { 0.3, -0.3 }, { 0, 1 } } })
hl.curve("liner", { type = "bezier", points = { { 1, 1 }, { 1, 1 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 6, bezier = "wind", style = "slide" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 6, bezier = "winIn", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "winOut", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "wind", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 1, bezier = "liner" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 30, bezier = "liner", style = "loop" })
hl.animation({ leaf = "fade", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "wind", style = "slidevert" })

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
    fullscreen_on_one_column = true,
    column_width             = 0.5,

    focus_fit_method         = 1,
    wrap_swapcol             = false,
    explicit_column_widths   = "0.5, 0.667, 1.0",
  },
})

-- Misc: keep the default wallpaper, no logo.
hl.config({
  misc = {
    force_default_wallpaper = -1,
    disable_hyprland_logo   = false,
  },
})

-- Input: keyboard layout, mouse, touchpad, gestures.
hl.config({
  input = {
    kb_layout    = "us",
    kb_variant   = "",
    kb_model     = "",
    kb_options   = "",
    kb_rules     = "",

    follow_mouse = 2,

    sensitivity  = 0,

    touchpad     = {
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
  name    = "asce1200:00-04f3:32e2-touchpad",

  enabled = 0,
})
