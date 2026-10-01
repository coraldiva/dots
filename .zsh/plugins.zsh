# ~/.zsh/plugins.zsh
# Declare which plugins to clone and which to load.
# Function definitions live in plugin-manager.zsh.

ZPLUGINDIR=$ZDOTDIR/plugins
export ZPLUGINDIR

# ---------------------------------------------------------------------------
# Clone phase
# List every GitHub repo you want on disk.
# Add '@<sha>' to pin a repo to a specific commit.
# ---------------------------------------------------------------------------
repos=(
  'zsh-users/zsh-completions'
  'zsh-users/zsh-autosuggestions'
  # 'zsh-users/zsh-syntax-highlighting'
  'zsh-users/zsh-history-substring-search'
  'zdharma-continuum/fast-syntax-highlighting'
)
plugin-clone $repos

# ---------------------------------------------------------------------------
# Source phase
# List plugins to load, in order.
# Order matters: zsh-syntax-highlighting should usually come last.
# ---------------------------------------------------------------------------
plugins=(
  zsh-completions
  zsh-autosuggestions
  zsh-history-substring-search
  # zsh-syntax-highlighting
  fast-syntax-highlighting
)
plugin-source $plugins

# Initialize the completion system after plugins are loaded.
# autoload -U compinit && compinit
