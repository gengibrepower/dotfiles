eval "$(zoxide init bash)"

zd() {
  if (( $# == 0 )); then
    builtin cd ~
  elif [[ -d $1 ]]; then
    builtin cd "$1"
  else
    z "$@" && pwd
  fi
}

alias cd=zd
