-- Everything that is not a keybind: monitor, autostart, environment, look,
-- animations, layouts, misc settings and input.

-- Monitor setup. Everything is left at the panel's preferred mode.
hl.monitor({
  output   = "eDP-1",
  mode     = "maxwidth", -- set fresh rates to 165Hz
  position = "auto",
  scale    = "auto",
  bitdepth = 8,
})

-- Started once when Hyprland comes up.
hl.on("hyprland.start", function()
  hl.exec_cmd("hypridle")
  hl.exec_cmd("awww-daemon")
  hl.exec_cmd("qs -d")
  hl.exec_cmd("fcitx5 -d")
  hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
  hl.exec_cmd("wl-paste --type text --watch cliphist store")
  hl.exec_cmd("wl-paste --type image --watch cliphist store")
  -- for xdg-desktop-portal-gtk xdg-desktop-portal-hyprland work
  hl.exec_cmd("dbus-update-activation-environment --systemd --all")
end)

-- Environment for the session.
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.env("MOZ_ENABLE_WAYLAND", "1")
-- hl.env("LIBVA_DRIVER_NAME", "nvidia")
-- hl.env("NVD_BACKEND", "direct")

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
    rounding       = 9,
    rounding_power = 2,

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
  -- enable touchpad
  name    = "asce1200:00-04f3:32e2-touchpad",

  enabled = 1,
})
-- Hyprland's blur options. They belong to the shell: the window rule at the
-- bottom keeps every window out of the blur, so the only surfaces that are
-- blurred are the ones the shell declares a region for.

hl.config({
  decoration = {

    -- active_opacity   = 0.95,
    -- inactive_opacity = 0.93,
    active_opacity   = 1.0,
    inactive_opacity = 1.0,

    blur             = {
      enabled           = false,
      size              = 14,
      passes            = 3,
      brightness        = 1.15,  -- lift the samples above their source
      contrast          = 0.92,  -- flatten them, so busy backgrounds calm down
      vibrancy          = 0.18,  -- put some colour back after the flattening
      noise             = 0.015, -- the faint grain real frosted glass has
      new_optimizations = true,
      -- Pinned off, not left to the default: each of these makes the blur
      -- reach surfaces that never asked for it. `popups` and
      -- `input_methods` would glass the shell's own tray menus and
      -- tooltips, `special` windows on a scratch workspace, and `xray`
      -- swaps what is sampled for every surface at once.
      xray              = false,
      special           = false,
      popups            = false,
      input_methods     = false,
      -- Hyprland's own default is true, which runs a blur pass behind
      -- every surface including fully opaque ones - invisible where it
      -- lands, but it means paying for blur nobody sees. False narrows
      -- that to surfaces that are actually see-through. The shell does not
      -- care either way: a declared region is blurred regardless (measured
      -- identical with the flag on and off), and no window is see-through
      -- any more, so nothing that shows blur loses it.
      ignore_opacity    = false,
    },
  },
})

-- The window rule that makes the rest of this file shell-only. Layer surfaces
-- (the bar, the four panels, the OSD, the notifications) are not windows, so
-- their own blur regions are untouched by it.
hl.window_rule({
  name    = "no-window-blur",
  match   = { class = ".*" },

  no_blur = true,
})



-- Launching things: terminal, browser, file manager, menu, the shell's own
-- panels, screenshot, fullscreen.

hl.bind("ALT + TAB", hl.dsp.exec_cmd("qs ipc call switcher toggle"))

hl.bind("SUPER + T", hl.dsp.exec_cmd("kitty -d ~"))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("qs ipc call idle toggle"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("kitty -e yazi"))

hl.bind("SUPER + W", hl.dsp.exec_cmd("qs ipc call wallpaper toggle"))
hl.bind("SUPER + semicolon", hl.dsp.exec_cmd("qs ipc call launcher toggle"))

hl.bind("CTRL + SHIFT + SPACE", hl.dsp.exec_cmd("pkill fcitx5 || fcitx5"))

hl.bind("SUPER + D", hl.dsp.exec_cmd("qs ipc call notifications dismiss_all"))
hl.bind("SUPER + SHIFT + D", hl.dsp.exec_cmd("qs ipc call notifications dnd_toggle"))

hl.bind("SUPER + Y", hl.dsp.exec_cmd("qs ipc call clipboard toggle"))

hl.bind("F6",
  hl.dsp.exec_cmd(
    [[grim -g "$(slurp -o -c "#ff0000ff")" - | tee ~/Pictures/Screenshots/sc-$(date "+%Y%m%d-%H:%M:%S").png | wl-copy]]))
-- Windows: focus, move, swap, the resize submap, and the monitor helpers.

hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + SHIFT + V", hl.dsp.window.cycle_next({ floating = true }))


hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("SUPER + F", function()
  local layouts   = { "scrolling", "monocle" }
  local workspace = hl.get_active_workspace()
  if hl.get_active_special_workspace() then
    workspace = hl.get_active_special_workspace()
  end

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

  if workspace.special then
    hl.workspace_rule({ workspace = tostring(workspace.name), layout = next_layout })
  else
    hl.workspace_rule({ workspace = "name:" .. tostring(workspace.name), layout = next_layout })
  end
end)

hl.bind("SUPER + O", function()
  local layouts   = { "dwindle", "master", }
  local workspace = hl.get_active_workspace()
  if hl.get_active_special_workspace() then
    workspace = hl.get_active_special_workspace()
  end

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

  if workspace.special then
    hl.workspace_rule({ workspace = tostring(workspace.name), layout = next_layout })
  else
    hl.workspace_rule({ workspace = "name:" .. tostring(workspace.name), layout = next_layout })
  end
end)


hl.bind("SUPER + CTRL + R",
  hl.dsp.submap("resize")
)
hl.on("keybinds.submap", function(name)
  if name == "resize" then
    hl.notification.create({
      text      = "Resize mode: H/J/K/L, Esc/Enter to exit",
      duration  = 2500,
      color     = "#04a5e5",
      font_size = 9,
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

hl.bind("SUPER + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))

hl.bind("SUPER + CTRL + H", hl.dsp.window.move({ direction = "left" }))
hl.bind("SUPER + CTRL + L", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + CTRL + K", hl.dsp.window.move({ direction = "up" }))
hl.bind("SUPER + CTRL + J", hl.dsp.window.move({ direction = "down" }))

hl.bind("SUPER + SHIFT + H", hl.dsp.window.swap({ direction = "l" }))
hl.bind("SUPER + SHIFT + L", hl.dsp.window.swap({ direction = "r" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.swap({ direction = "u" }))
hl.bind("SUPER + SHIFT + J", hl.dsp.window.swap({ direction = "d" }))
-- Layouts and workspaces: layout-specific actions, window groups, workspaces 1-10,
-- and the relative workspace keys.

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

hl.bind("SUPER + left", layout_bind({
  scrolling = hl.dsp.layout("consume_or_expel prev"),
  dwindle   = hl.dsp.layout("preselect left"),
  master    = hl.dsp.layout("orientationleft"),
}))

hl.bind("SUPER + right", layout_bind({
  scrolling = hl.dsp.layout("consume_or_expel next"),
  dwindle   = hl.dsp.layout("preselect right"),
  master    = hl.dsp.layout("orientationright"),
}))

hl.bind("SUPER + down", layout_bind({
  scrolling = hl.dsp.layout("consume"),
  dwindle   = hl.dsp.layout("preselect bottom"),
  master    = hl.dsp.layout("orientationbottom"),
}))

hl.bind("SUPER + up", layout_bind({
  scrolling = hl.dsp.layout("expel"),
  dwindle   = hl.dsp.layout("preselect top"),
  master    = hl.dsp.layout("orientationtop"),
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

hl.bind("SUPER + g", hl.dsp.group.toggle())
hl.bind("SUPER + ALT + g", hl.dsp.group.lock())
hl.bind("SUPER + ALT + bracketleft", hl.dsp.group.next())
hl.bind("SUPER + ALT + bracketright", hl.dsp.group.prev())
hl.bind("SUPER + ALT + h", hl.dsp.window.move({ direction = "l", group_aware = true }))
hl.bind("SUPER + ALT + l", hl.dsp.window.move({ direction = "r", group_aware = true }))
hl.bind("SUPER + ALT + k", hl.dsp.window.move({ direction = "u", group_aware = true }))
hl.bind("SUPER + ALT + j", hl.dsp.window.move({ direction = "d", group_aware = true }))

for i = 1, 10 do
  local key = i % 10
  hl.bind("SUPER + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

for i = 1, 2 do
  local keys    = { "p", "n" }
  local prefix  = { "r-", "r+" }
  local descdir = { "left", "right" }
  hl.bind("SUPER + " .. keys[i], hl.dsp.focus({ workspace = prefix[i] .. "1" }),
    { description = "Workspace: Focus " .. descdir[i] })
end
for i = 1, 2 do
  local keys   = { "p", "n" }
  local prefix = { "m-", "m+" }
  hl.bind("CTRL + SUPER + " .. keys[i], hl.dsp.focus({ workspace = prefix[i] .. "1" }))
end
-- System: floating toggle, game mode, minimize/restore, the scratch workspace and
-- the mouse binds.

-- Game mode: no gaps, no animations, no blur, opaque windows. Leaving it
-- reloads this config, which is what puts all of that back.
hl.bind("SUPER + F1", function()
  local game_mode = (hl.get_config("animations.enabled") == false)

  if game_mode then
    hl.exec_cmd("hyprctl reload")
    return
  end
  hl.config({
    general = {
      gaps_in     = 0,
      gaps_out    = 0,
      border_size = 0,
    },

    animations = {
      enabled = false,
    },

    decoration = {
      shadow           = { enabled = false },
      blur             = { enabled = false },
      rounding         = 0,
      active_opacity   = 1.0,
      inactive_opacity = 1.0,
    }
  })
end)

-- Hyprland has no minimize: a window is parked on special:minimized and
-- carries the tag, which is the whole protocol between these binds.
local MINIMIZE_TAG = "minimized"
local MINIMIZE_WS  = "special:minimized"

local function workspace_name(ws)
  if ws and ws.name and ws.name ~= "" then
    return ws.name
  end
  return nil
end

local function restore_target()
  local here = workspace_name(hl.get_active_workspace())
  if here ~= nil and not here:match("^special:") then
    return here
  end
  for _, monitor in ipairs(hl.get_monitors()) do
    if monitor.focused then
      local regular = workspace_name(monitor.active_workspace)
      if regular ~= nil then
        return regular
      end
    end
  end
  return "1"
end

local function minimize_state(win)
  for _, tag in ipairs(win.tags or {}) do
    if tag == MINIMIZE_TAG then
      return true
    end
  end
  return false
end

local function minimize_window(win)
  hl.dispatch(hl.dsp.window.tag({ tag = MINIMIZE_TAG, window = win }))
  hl.dispatch(hl.dsp.window.move({ workspace = MINIMIZE_WS, window = win, follow = false }))
end

local function clear_minimize_tags(win)
  local keep = {}
  for _, tag in ipairs(win.tags or {}) do
    if tag ~= MINIMIZE_TAG and not tag:match("^ws:") then
      keep[#keep + 1] = tag
    end
  end

  hl.dispatch(hl.dsp.window.clear_tags({ window = win }))
  for _, tag in ipairs(keep) do
    hl.dispatch(hl.dsp.window.tag({ tag = tag, window = win }))
  end
end

local function restore_window(win, focus)
  local target = restore_target()
  hl.dispatch(hl.dsp.window.move({ workspace = target, window = win, follow = focus == true }))
  clear_minimize_tags(win)
end

hl.bind("SUPER + M", function()
  local win = hl.get_active_window()
  if not win then return end

  if minimize_state(win) then
    restore_window(win, true)
  else
    minimize_window(win)
  end
end)

hl.bind("SUPER + SHIFT + M", function()
  local hadFocus = hl.get_active_window() ~= nil
  local focused  = false
  for _, win in ipairs(hl.get_windows()) do
    if minimize_state(win) then
      restore_window(win, false)
      if not hadFocus and not focused then
        hl.dispatch(hl.dsp.focus({ window = win }))
        focused = true
      end
    end
  end
end)
--------------------------------------------------------------------------


hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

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
-- The logout submap, and the notification that lists its keys.

hl.bind("SUPER + escape", hl.dsp.submap("logout"))

hl.on("keybinds.submap", function(name)
  if name == "logout" then
    hl.notification.create({
      text      = "c - reload\ne - exit\nr - reboot\ns - suspend\nS - poweroff\nl - lock",
      duration  = 4500,
      color     = "#d20f39",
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
    hl.dispatch(hl.dsp.exec_cmd("~/.local/share/quickshell-lockscreen/lock.sh"))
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
-- Window rules: no maximize requests, the XWayland drag fix, and where
-- hyprland-run puts its window.

local suppressMaximizeRule = hl.window_rule({
  name           = "suppress-maximize-events",
  match          = { class = ".*" },

  suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(true)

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
  name    = "firefox-opaque",
  match   = { class = "firefox" },
  opacity = "1.0 override 1.0 override 1 override",
})
