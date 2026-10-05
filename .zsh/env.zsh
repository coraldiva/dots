# ~/.zsh/env.zsh

# export PATH=$PATH:/home/haruka/Project/EDA/questa_fse/bin
# export SALT_LICENSE_SERVER="$SALT_LICENSE_SERVER;/home/haruka/.altera.quartus/questa_lic.dat"
# export PATH=$PATH:/home/haruka/.local/share/nvim/mason/packages/verible/verible-v0.0-4053-g89d4d98a/bin

# pnpm
export PNPM_HOME='/home/yuki/.local/share/pnpm'
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# to run zed
export PATH=$HOME/.local/bin:$PATH

# starship
# Cache Starship initialization
# eval "$(starship init zsh)"
if command -v starship >/dev/null 2>&1; then
    STARSHIP_CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/starship/init.zsh"
    if [[ ! -f "$STARSHIP_CACHE" ]] || [[ $(command -v starship) -nt "$STARSHIP_CACHE" ]]; then
        mkdir -p "$(dirname "$STARSHIP_CACHE")"
        starship init zsh > "$STARSHIP_CACHE"
    fi
    source "$STARSHIP_CACHE"
else
    PS1='%B%F{green}%n@%m%f %B%F{blue}%~%f %# '
fi

# zoxide
# Cache zoxide initialization
if command -v zoxide >/dev/null 2>&1; then
    ZOXIDE_CACHE="${XDG_CACHE_HOME:-$HOME/.cache}/zoxide/init.zsh"
    if [[ ! -f "$ZOXIDE_CACHE" ]] || [[ $(command -v zoxide) -nt "$ZOXIDE_CACHE" ]]; then
        mkdir -p "$(dirname "$ZOXIDE_CACHE")"
        zoxide init zsh > "$ZOXIDE_CACHE"
    fi
    source "$ZOXIDE_CACHE"
fi
# ~/.zsh/prompt.zsh


# Set rootless Docker socket path
# export DOCKER_HOST=unix://$XDG_RUNTIME_DIR/docker.sock
