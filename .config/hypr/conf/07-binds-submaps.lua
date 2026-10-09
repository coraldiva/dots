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
