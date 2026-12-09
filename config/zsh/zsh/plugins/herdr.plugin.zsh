alias h='herdr'

source <(herdr completion zsh)

# Workspace label for the current directory: <repo>/<branch> inside git, so every
# repo's `dev` worktree reads as `myrepo/dev`, not a sidebar full of `dev`.
# Outside git, the last two path segments.
_herdr_workspace_label() {
  local common branch repo
  common=$(git rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || {
    print -r -- "${PWD:h:t}/${PWD:t}"
    return
  }
  # A worktree's common dir is the main checkout's .git, or a bare repo such as
  # myrepo/.bare or myrepo.git; the repo name sits one level up for the first two.
  case ${common:t} in
    .git|.bare) repo=${common:h:t} ;;
    *)          repo=${${common:t}%.git} ;;
  esac
  branch=$(git branch --show-current 2>/dev/null)
  print -r -- "$repo/${branch:-${PWD:t}}"
}

# Open a herdr workspace here, labelled by _herdr_workspace_label.
hh() {
  herdr workspace create --cwd "$PWD" --label "$(_herdr_workspace_label)" --focus
}

# Claude Code does not know herdr renders OSC 8 hyperlinks, so it prints links as
# plain text there; FORCE_HYPERLINK makes it emit them as links.
[ "$TERM_PROGRAM" = herdr ] && export FORCE_HYPERLINK=1
