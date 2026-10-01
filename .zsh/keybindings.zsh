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
