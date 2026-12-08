autoload -Uz compinit
compinit -u

setopt auto_cd
setopt auto_pushd
setopt pushd_ignore_dups
setopt pushdminus

# Report the shell's directory to the terminal (OSC 7) before every prompt, so a
# new tab or pane opens here. Per prompt, not per cd: after yazi quits without a
# cd, its own last report must be overwritten.
function _report_cwd() {
  printf '\e]7;file://%s%s\a' "$HOST" "$PWD"
}
autoload -Uz add-zsh-hook
add-zsh-hook precmd _report_cwd

function d() {
  if [[ -n $1 ]]; then
    dirs "$@"
  else
    dirs -v | head -n 10
  fi
}
compdef _dirs d

alias -g ...='../..'
alias -g ....='../../..'
alias -g .....='../../../..'
alias -g ......='../../../../..'

alias -- -='cd -'
alias 1='cd -1'
alias 2='cd -2'
alias 3='cd -3'
alias 4='cd -4'
alias 5='cd -5'
alias 6='cd -6'
alias 7='cd -7'
alias 8='cd -8'
alias 9='cd -9'

alias l='ls -lAh'
alias ll='ls -lh'
alias la='ls -lah'
