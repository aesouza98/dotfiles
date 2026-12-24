# dotfiles

Personal dotfiles for macOS and Linux, managed with GNU Stow.

## Branches

| Branch | Platform |
|--------|----------|
| macos  | macOS    |
| master | Linux    |

## Setup

1. Install GNU Stow and the tools used by the config:

```sh
brew install stow eza fd ripgrep bat zoxide fzf lazygit helix neovim deja
```

2. Clone the repo:

```sh
git clone git@github.com:aesouza98/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
git checkout macos   # or master for Linux
```

3. Apply the package:

```sh
stow --dotfiles -t ~ home
```

The `--dotfiles` flag maps `dot-SOMETHING` to `.SOMETHING` in `~`, so `home/dot-config/` becomes `~/.config/`, `home/dot-zshenv` becomes `~/.zshenv`, and so on.

4. Open a new shell. zinit clones itself and installs the zsh plugins on first start.

## Agent skills

Skills for Claude Code and Devin. Stow links them with the rest of the `home` package.

| Path in `home/` | Target in `~` | Summary |
|---|---|---|
| `dot-claude/skills/review/SKILL.md` | `.claude/skills/review` | `/review` for Claude Code and Devin: simple, read-only PR review. |
| `dot-claude/commands/deep-review.md` | `.claude/commands` | `/deep-review` for Claude Code: clone, parallel review subagents, confirmed findings. |
| `dot-config/devin/skills/deep-review/SKILL.md` | `.config/devin/skills` | `/deep-review` for Devin. Pins the Fusion model. |
| `dot-config/devin/skills/review` | `.config/devin/skills` | Symlink to `dot-claude/skills/review`. |
| `dot-config/devin/agents/deep-reviewer.md` | `.config/devin/agents` | Read-only subagent profile that `/deep-review` uses in Devin. |

The two `deep-review` files have the same procedure. Apply each change to the two files.
