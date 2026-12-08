if ! (( $+commands[eza] )); then
  print "eza.plugin.zsh: eza not found" >&2
  return 1
fi

# `ls` stays the system one. eza reads its paths from stdin when stdin is not a
# terminal and no path is given (eza-community/eza#1725), so a bare `ls` hangs
# in scripts and agent shells.
alias  l='eza -ahlF --group-directories-first'
alias ll='eza -lhF --group-directories-first'
alias la='eza -aalF --group-directories-first'
alias lt='eza -aT --group-directories-first'
