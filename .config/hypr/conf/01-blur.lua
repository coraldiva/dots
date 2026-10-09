-- Hyprland's blur options. They belong to the shell: the window rule at the
-- bottom keeps every window out of the blur, so the only surfaces that are
-- blurred are the ones the shell declares a region for.

hl.config({
  decoration = {
    blur = {
      enabled           = true,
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
  name  = "no-window-blur",
  match = { class = ".*" },

  no_blur = true,
})
