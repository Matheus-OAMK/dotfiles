# follow XDG base dir specification
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/state"

# bootstrap .zshrc to ~/.config/zsh/.zshrc, any other zsh config files can also reside here
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

# --- Hyprshot (SCREENSHOTS) ---
export HYPRSHOT_DIR="$HOME/Pictures/Screenshots"

# --- FZF ---
_fd='fd --follow --hidden --no-ignore --exclude .git --exclude node_modules'
export FZF_DEFAULT_OPTS="--layout=reverse --border=rounded --margin=3% --color=dark"
export FZF_DEFAULT_COMMAND="$_fd --type f"
export FZF_CTRL_T_COMMAND="$_fd"
export FZF_ALT_C_COMMAND="$_fd --type d"
unset _fd
export FZF_CTRL_T_OPTS="
  --preview 'if [[ -d {} ]]; then eza -a --tree --level=2 --group-directories-first --color=always --icons=always -I \".git|node_modules|*.lock|*.pid|*.sock|*.log\" {}; else bat --color=always --style=numbers --line-range=:300 {}; fi'
  --preview-window 'right,50%,<40(hidden)'
  --bind 'ctrl-/:toggle-preview'
  --bind 'ctrl-y:execute-silent(realpath -s -- {+} | wl-copy -n)+abort'
  --header 'Ctrl-Y: copy path · Ctrl-/: toggle preview'"
export FZF_ALT_C_OPTS="
  --preview 'eza -a --tree --level=2 --group-directories-first --color=always --icons=always -I \".git|node_modules|*.lock|*.pid|*.sock|*.log\" {}'
  --preview-window 'right,50%,<40(hidden)'
  --bind 'ctrl-/:toggle-preview'
  --bind 'ctrl-y:execute-silent(realpath -s -- {+} | wl-copy -n)+abort'
  --header 'Ctrl-Y: copy path · Ctrl-/: toggle preview'"
export FZF_CTRL_R_OPTS="
  --bind 'ctrl-y:execute-silent(echo -n {2..} | wl-copy)+abort'
  --header 'Ctrl-Y: copy to clipboard'"

# --- PNPM ---
export PNPM_HOME="$XDG_DATA_HOME/pnpm"

# --- Pi ---
export PI_CODING_AGENT_DIR="$XDG_CONFIG_HOME/pi"

# --- PATH ---
typeset -U path PATH
path=("$HOME/.local/bin" "$PNPM_HOME/bin" $path)
export PATH

# DEFAULT APPS
export EDITOR="nvim"
export VISUAL="nvim"
export TERMINAL="kitty"

# --- Git ---
export GIT_CONFIG_GLOBAL="$XDG_CONFIG_HOME/git/config"

# --- Rust ---
export RUSTUP_HOME="$XDG_DATA_HOME"/rustup
export CARGO_HOME="$XDG_DATA_HOME"/cargo

# --- Python ---
export PYTHON_HISTORY=$XDG_STATE_HOME/python_history
export PYTHONPYCACHEPREFIX=$XDG_CACHE_HOME/python
export PYTHONUSERBASE=$XDG_DATA_HOME/python
export PYTHON_EGG_CACHE="$XDG_CACHE_HOME"/python-eggs

