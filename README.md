# zsh-rust

An [oh-my-zsh](https://ohmyz.sh/) plugin for managing Rustup mirror sources.

Replaces hardcoded `RUSTUP_UPDATE_ROOT` / `RUSTUP_DIST_SERVER` exports in `.zshrc` with a switchable mirror manager.

## Requirements

- [oh-my-zsh](https://ohmyz.sh/)
- [Rustup](https://rustup.rs/) (optional — plugin just sets env vars)

## Installation

### oh-my-zsh

```zsh
git clone https://github.com/shalk/zsh-rust ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-rust
```

Add `zsh-rust` to the plugins list in `~/.zshrc`:

```zsh
plugins=(... zsh-rust)
```

Reload your shell:

```zsh
source ~/.zshrc
```

### zinit

```zsh
zinit light shalk/zsh-rust
```

### Manual

```zsh
source /path/to/zsh-rust/zsh-rust.plugin.zsh
```

## Usage

### Switch mirror

```zsh
rustup-mirror use tuna      # TUNA (Tsinghua University)
rustup-mirror use ustc      # USTC (University of Science and Technology of China)
rustup-mirror use official  # Official rust-lang.org servers
```

### Show current mirror

```zsh
rustup-mirror current
```

Output:

```
current mirror: tuna (TUNA - Tsinghua)
  RUSTUP_UPDATE_ROOT=https://mirrors.tuna.tsinghua.edu.cn/rustup/rustup
  RUSTUP_DIST_SERVER=https://mirrors.tuna.tsinghua.edu.cn/rustup
```

### Tab completion

```zsh
rustup-mirror use <TAB>
# tuna  ustc  official
```

## Configuration

Set `ZSH_RUST_MIRROR` before the plugin is loaded to change the default mirror (defaults to `tuna`):

```zsh
# ~/.zshrc — set before plugins=() or before `source $ZSH/oh-my-zsh.sh`
ZSH_RUST_MIRROR=ustc

plugins=(... zsh-rust)
```

| Variable | Default | Description |
|----------|---------|-------------|
| `ZSH_RUST_MIRROR` | `tuna` | Default mirror: `tuna`, `ustc`, or `official` |

## Migrating from hardcoded exports

Remove these lines from your `.zshrc`:

```zsh
# Remove these:
export RUSTUP_UPDATE_ROOT=https://mirrors.tuna.tsinghua.edu.cn/rustup/rustup
export RUSTUP_DIST_SERVER=https://mirrors.tuna.tsinghua.edu.cn/rustup
```

The plugin sets these variables automatically on shell startup using `ZSH_RUST_MIRROR`.

## License

MIT
