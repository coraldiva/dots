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

hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
