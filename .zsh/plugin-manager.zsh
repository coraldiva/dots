# ~/.zsh/plugin-manager.zsh
# Source: https://github.com/mattmc3/zsh_unplugged (Unlicense)
#
# Two separate functions:
#   plugin-clone  - clone repos only, do not source them
#   plugin-source - source plugins, optionally via zsh-defer
#
# Splitting clone and load lets you handle non-standard cases:
#   - tools that only need to be added to $PATH
#   - projects with nested plugins (e.g. zsh-utils)
#   - frameworks like Oh-My-Zsh that need lib/ loaded first

# Clone a plugin repo, identify its init file, and create a symlink.
# Does NOT source the plugin - use plugin-source for that.
#
# Usage:
#   plugin-clone zsh-users/zsh-autosuggestions
#   plugin-clone 'zsh-users/zsh-syntax-highlighting@<sha>'   # pin to commit
function plugin-clone {
  local plugin repo commitsha plugdir initfile initfiles=()
  ZPLUGINDIR=${ZPLUGINDIR:-${ZDOTDIR:-$HOME/.config/zsh}/plugins}
  for plugin in $@; do
    repo="$plugin"
    clone_args=(-q --depth 1 --recursive --shallow-submodules)
    # Pin repo to a specific commit sha if provided
    if [[ "$plugin" == *'@'* ]]; then
      repo="${plugin%@*}"
      commitsha="${plugin#*@}"
      clone_args+=(--no-checkout)
    fi
    plugdir=$ZPLUGINDIR/${repo:t}
    initfile=$plugdir/${repo:t}.plugin.zsh
    if [[ ! -d $plugdir ]]; then
      echo "Cloning $repo..."
      git clone "${clone_args[@]}" https://github.com/$repo $plugdir
      if [[ -n "$commitsha" ]]; then
        git -C $plugdir fetch -q origin "$commitsha"
        git -C $plugdir checkout -q "$commitsha"
      fi
    fi
    # Create a standard init-file symlink if one does not exist.
    # This avoids searching for the entry file on every shell startup.
    if [[ ! -e $initfile ]]; then
      initfiles=($plugdir/*.{plugin.zsh,zsh-theme,zsh,sh}(N))
      (( $#initfiles )) && ln -sf $initfiles[1] $initfile
    fi
  done
}

# Source one or more already-cloned plugins.
# Accepts either a bare plugin name (resolved under $ZPLUGINDIR)
# or an absolute path.
#
# Usage:
#   plugin-source zsh-autosuggestions
#   plugin-source zsh-utils/history
#   plugin-source /absolute/path/to/plugin
function plugin-source {
  local plugdir
  ZPLUGINDIR=${ZPLUGINDIR:-${ZDOTDIR:-$HOME/.config/zsh}/plugins}
  for plugdir in $@; do
    [[ $plugdir = /* ]] || plugdir=$ZPLUGINDIR/$plugdir
    fpath+=$plugdir
    local initfile=$plugdir/${plugdir:t}.plugin.zsh
    # Use zsh-defer if available for faster startup, otherwise source directly.
    (( $+functions[zsh-defer] )) && zsh-defer . $initfile || . $initfile
  done
}


# Update every cloned plugin in place with git pull.
# Skips any directory that is not a git repo.
#
# Usage:
#   plugin-update
function plugin-update {
  ZPLUGINDIR=${ZPLUGINDIR:-$HOME/.config/zsh/plugins}
  for d in $ZPLUGINDIR/*/.git(/); do
    echo "Updating ${d:h:t}..."
    command git -C "${d:h}" pull --ff --recurse-submodules --depth 1 --rebase --autostash
  done
}
