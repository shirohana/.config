zinit ice \
  from="gh-r" \
  atclone="./zoxide init zsh --no-cmd > zoxide.zsh" \
  atpull="%atclone" \
  src="zoxide.zsh"
zinit light ajeetdsouza/zoxide

if ! (( $+commands[zoxide] )); then
  print "zoxide.plugin.zsh: zoxide not found" >&2
  return 1
fi

function z() {
  __zoxide_z "$@"
}
