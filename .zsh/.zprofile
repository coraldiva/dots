# ~/.zsh/.zprofile
#
# Read by the "login shell". When SDDM starts a session, it goes exactly through the login shell:
#
#   sddm → /usr/share/sddm/scripts/wayland-session → zsh --login → exec /usr/bin/start-hyprland
#
# However, .zshrc (i.e., env.zsh) is only read by **interactive** shells. SDDM uses a non-interactive
# login shell and does not read it — so PATH placed in env.zsh **does not reach Hyprland**,
# and programs launched from the application menu (as well as things started by exec_cmd such as qs, fcitx5)
# cannot see pnpm either.
#
# Put session-level environment variables here; Hyprland and all its child processes will inherit them.

# pnpm — node / npm / npx / pnpm are all in this directory
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac

# User-level bin (Zed's zed symlink, starship, etc.)
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) export PATH="$HOME/.local/bin:$PATH" ;;
esac
