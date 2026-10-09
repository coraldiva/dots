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
