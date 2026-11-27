ZSH="$HOME/.config/zsh"
ZSH_CACHE_DIR="$HOME/.cache/zsh"
ZSH_COMPLETION_DIR="$ZSH_CACHE_DIR/completions"

export LANG=en_US.UTF-8
export EDITOR='nvim'
export LESS="-R"
export GPG_TTY=$TTY

# Must run before init.zsh starts p10k's gitstatusd, which inherits this limit.
# The daemon keeps the packfiles of every repo visited in the shell open; macOS
# starts shells at 256 files, and past that it answers "not a repo" and the git
# segment goes blank. 10240 is about twice the peak measured (5649) walking 83
# worktrees of a 164-pack repo. Raise-only, clamped to the hard limit.
() {
  local want=10240 soft=$(ulimit -Sn) hard=$(ulimit -Hn)
  [[ $soft == <-> ]] || return 0
  [[ $hard == <-> ]] && (( hard < want )) && want=$hard
  (( soft < want )) && ulimit -Sn $want 2>/dev/null
  return 0
}

# Required GitHub CLI installed:
# 1. brew install gh
# 2. gh auth login
# 3. gh extension install github/gh-copilot
_ENABLE_GITHUB_COPILOT=$(( ${+commands[gh]} ))

source "$ZSH/init.zsh"

unset _ENABLE_GITHUB_COPILOT

# 啟用選單選擇
zstyle ':completion:*' menu select

# 補全時顯示說明
zstyle ':completion:*' format '%F{yellow}-- %d --%f'

# 補全排序（命令靠前）
# zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=**'

# 補全時自動加上 `/` 或空格
# zstyle ':completion:*' list-dirs-first true

# mkdir -p "$ZSH_CACHE_DIR/completions"
# (( ${fpath[(Ie)"$ZSH_CACHE_DIR/completions"]} )) || fpath=("$ZSH_CACHE_DIR/completions" $fpath)

[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

export CPPFLAGS="-I/opt/homebrew/include"
export LDFLAGS="-L/opt/homebrew/lib"
export PKG_CONFIG_PATH="/opt/homebrew/lib/pkgconfig"

# bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
[[ ! -f ~/.zshrc.local ]] || source ~/.zshrc.local

# Added by codebase-memory-mcp install
export PATH="$HOME/.local/bin:$PATH"
eval "$(mise activate zsh)"
export HUSKY=0

export PATH="$HOME/.local/share/mise/shims:$PATH"
