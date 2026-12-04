uname=$(uname -s)

# Load correct homebrew
if [[ "$uname" == "Darwin" ]] ; then
  : # brew shellenv lives in ~/.zprofile (must run after path_helper)
elif grep -q '^ID=alpine' /etc/os-release; then
elif grep -q '^ID=arch' /etc/os-release; then
else
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# Settings for ripgrep
export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/.ripgreprc"
# FZF configurations
# Installed via brew so its already included in path
# adding config for default options
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --ansi'
export FZF_DEFAULT_COMMAND='fd -H -I --type f --color=always'

# for brew analytics
export HOMEBREW_NO_ANALYTICS=1

# Brewfile location
export HOMEBREW_BUNDLE_FILE="$HOME/.config/brewfile/.Brewfile"

# for elixir iex session history configs
export ERL_AFLAGS="-kernel shell_history enabled"

# starship prompt config path
export STARSHIP_CONFIG=~/.config/starship/starship.toml

# k9s config path
export K9S_CONFIG_DIR=~/.config/k9s

# Hledger
export LEDGER_FILE="$HOME/Documents/paisa/2025.journal"

# Tealdeer config override
export TEALDEER_CONFIG_DIR=~/.config/tealdeer/

# User-local binaries (pipx, factory, ...). $HOME so it works for any username; skip if already on PATH.
[[ ":$PATH:" == *":$HOME/.local/bin:"* ]] || export PATH="$PATH:$HOME/.local/bin"

# For GPG
export GPG_TTY=$(tty)

# pnpm
export PNPM_HOME="/Users/praveen/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac
# pnpm end
export PATH="$PATH:/Applications/Obsidian.app/Contents/MacOS"
export PATH="$PATH:/Applications/Codex.app/Contents/Resources"
