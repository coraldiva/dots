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
