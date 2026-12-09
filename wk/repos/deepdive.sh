# shellcheck shell=bash disable=SC2034  # sourced by wk, which reads these
# deepdive: ddwt owns worktrees, so each gets its own .env, ports and database.
# The app is started by wk in a second tmux window, so panes open without waiting on the build.
# Closing the tab runs wk_stop (docker compose down in the worktree, using its .env), which
# keeps the worktree, branch and wt_ database; ddwt rm (via wk rm) removes those.
WK_UP="docker compose up -d --build"

# Checked by wk new before anything is created.
wk_check_name() {
  case "$1" in
    *[!a-z0-9-]*) echo "ddwt names use only lowercase letters, digits and '-'; try: wk new $(slug "$1")" ;;
    *) [ "${#1}" -le 30 ] || echo "ddwt names are at most 30 characters; '$1' has ${#1}" ;;
  esac
}

wk_create() { # <name> <path> <branch> <base>
  need ddwt
  if [ -n "$4" ]; then
    ddwt start "$1" --no-up
  else
    ddwt start "$1" --branch "$3" --no-up
  fi
}

wk_remove() { need ddwt; ddwt rm "$1"; }
