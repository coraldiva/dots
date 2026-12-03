source $ZDOTDIR/plugin-manager.zsh
source $ZDOTDIR/plugins.zsh
source $ZDOTDIR/completion.zsh

#hitory setting
HISTFILE=~/.histfile
HISTSIZE=1000
SAVEHIST=1000

# History Behavior Options
setopt APPEND_HISTORY       # Append to history file immediately
setopt SHARE_HISTORY        # Share history across all active windows
setopt HIST_IGNORE_DUPS     # Ignore identical consecutive commands
setopt HIST_IGNORE_ALL_DUPS # Drop older duplicates from history
setopt HIST_IGNORE_SPACE    # Ignore commands starting with a space
setopt HIST_REDUCE_BLANKS   # Remove blank lines from the history


# alias ls='ls --color=auto'
alias ls='eza'
alias la='eza -la'
alias grep='grep --color=auto'
alias vi='nvim'
alias dot='git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# ~/.zsh/env.zsh

# pnpm
export PNPM_HOME="$HOME/.local/share/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

#to run bin command
#This must come after "pnpm"
case ":$PATH:" in
  *":$HOME/.local/bin:"*) ;;
  *) export PATH="$HOME/.local/bin:$PATH" ;;
esac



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


# Set rootless Docker socket path
# export DOCKER_HOST=unix://$XDG_RUNTIME_DIR/docker.sock
# ~/.zsh/keybindings.zsh

bindkey -v

# delete
bindkey '\e[3~' delete-char
bindkey "^H" backward-delete-char
bindkey "^?" backward-delete-char
bindkey "^d" delete-char-or-list

# stty
stty eof '^-'
stty eof undef

# navget history
bindkey "^n" up-line-or-history
bindkey "^p" down-line-or-history
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey -M vicmd 'k' history-substring-search-up
bindkey -M vicmd 'j' history-substring-search-down

#cursor
bindkey "^f" forward-char
bindkey "^b" backward-char



#-------------------------------------------------------------
# 自动加载钩子管理工具
autoload -Uz add-zsh-hook

# 命令执行结束后，将标题重置为当前目录和Shell名称
_xterm_title_precmd () {
    print -Pn -- '\e]2;%~ : zsh\a'
}

# 命令开始执行前，将标题设置为正在运行的命令
_xterm_title_preexec () {
    # $1 是即将执行的完整命令字符串
    print -Pn -- '\e]2;%~ : ' && print -n -- "${(q)1}\a"
}

# 仅在 Alacritty 等兼容终端中启用钩子
if [[ "$TERM" == (alacritty*|xterm*|rxvt*) ]]; then
    add-zsh-hook precmd _xterm_title_precmd
    add-zsh-hook preexec _xterm_title_preexec
fi
#-------------------------------------------------------------
