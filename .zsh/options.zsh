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
alias hx='helix'
alias dot='git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'
