# dotfiles

## Setup

After cloning or pulling, run this from the repository root.

```sh
sh setup.sh
```

## Shell activation

If mise is already active, skip this step. Otherwise, add the line for your shell once and open a new terminal. If you installed mise elsewhere and it is on your PATH, replace `~/.local/bin/mise` with `mise`.

**Zsh** — `~/.zshrc`

```zsh
eval "$(~/.local/bin/mise activate zsh)"
```

**Bash** — `~/.bashrc` (or `~/.bash_profile` if your login shell skips `~/.bashrc`)

```bash
eval "$(~/.local/bin/mise activate bash)"
```

**Fish** — `~/.config/fish/config.fish`

```fish
~/.local/bin/mise activate fish | source
```
