# zsh-rust.plugin.zsh
# oh-my-zsh plugin for managing Rustup mirror sources
#
# Usage:
#   rustup-mirror use tuna      # switch to TUNA mirror
#   rustup-mirror use ustc      # switch to USTC mirror
#   rustup-mirror use official  # switch to official servers
#   rustup-mirror current       # show current mirror
#
# Configuration (set before sourcing):
#   ZSH_RUST_MIRROR=tuna   # default mirror: tuna, ustc, or official (default: tuna)

: ${ZSH_RUST_MIRROR:=tuna}

# Mirror definitions
_zsh_rust_mirror_url() {
  local mirror="$1"
  case "$mirror" in
    tuna)
      echo "RUSTUP_UPDATE_ROOT=https://mirrors.tuna.tsinghua.edu.cn/rustup/rustup"
      echo "RUSTUP_DIST_SERVER=https://mirrors.tuna.tsinghua.edu.cn/rustup"
      ;;
    ustc)
      echo "RUSTUP_UPDATE_ROOT=https://mirrors.ustc.edu.cn/rust-static/rustup"
      echo "RUSTUP_DIST_SERVER=https://mirrors.ustc.edu.cn/rust-static"
      ;;
    official)
      echo "RUSTUP_UPDATE_ROOT=https://static.rust-lang.org/rustup"
      echo "RUSTUP_DIST_SERVER=https://static.rust-lang.org"
      ;;
    *)
      echo "Unknown mirror: $mirror. Use: tuna, ustc, official" >&2
      return 1
      ;;
  esac
}

function rustup-mirror() {
  local subcmd="$1"
  local mirror="$2"

  case "$subcmd" in
    use)
      if [[ -z "$mirror" ]]; then
        echo "Usage: rustup-mirror use <tuna|ustc|official>" >&2
        return 1
      fi
      local lines
      lines=$(_zsh_rust_mirror_url "$mirror") || return 1

      export RUSTUP_UPDATE_ROOT="${lines%%$'\n'*}"
      export RUSTUP_DIST_SERVER="${lines##*$'\n'}"
      # Strip variable name prefix
      export RUSTUP_UPDATE_ROOT="${RUSTUP_UPDATE_ROOT#RUSTUP_UPDATE_ROOT=}"
      export RUSTUP_DIST_SERVER="${RUSTUP_DIST_SERVER#RUSTUP_DIST_SERVER=}"

      echo "Switched to $mirror mirror"
      echo "  RUSTUP_UPDATE_ROOT=$RUSTUP_UPDATE_ROOT"
      echo "  RUSTUP_DIST_SERVER=$RUSTUP_DIST_SERVER"
      ;;
    current)
      if [[ -z "$RUSTUP_DIST_SERVER" ]]; then
        echo "No mirror set (using rustup defaults)"
      else
        # Detect which mirror is active
        case "$RUSTUP_DIST_SERVER" in
          *tuna*)   echo "current mirror: tuna (TUNA - Tsinghua)" ;;
          *ustc*)   echo "current mirror: ustc (USTC)" ;;
          *rust-lang*|*static.rust-lang*) echo "current mirror: official" ;;
          *) echo "current mirror: custom" ;;
        esac
        echo "  RUSTUP_UPDATE_ROOT=$RUSTUP_UPDATE_ROOT"
        echo "  RUSTUP_DIST_SERVER=$RUSTUP_DIST_SERVER"
      fi
      ;;
    ""|--help|-h)
      echo "Usage:"
      echo "  rustup-mirror use <tuna|ustc|official>  switch mirror"
      echo "  rustup-mirror current                   show current mirror"
      ;;
    *)
      echo "Unknown subcommand: $subcmd" >&2
      echo "Usage: rustup-mirror use <tuna|ustc|official> | current" >&2
      return 1
      ;;
  esac
}

# Tab completion
function _rustup_mirror() {
  local state
  _arguments \
    '1:subcommand:(use current)' \
    '*::args:->args'

  case "$state" in
    args)
      case "$words[1]" in
        use) compadd tuna ustc official ;;
      esac
      ;;
  esac
}
compdef _rustup_mirror rustup-mirror

# Apply default mirror at startup
rustup-mirror use "$ZSH_RUST_MIRROR" > /dev/null 2>&1
