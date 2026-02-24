# Dotfiles

Configuration de mon environnement de développement macOS.

## Installation

```bash
# Cloner le repo
git clone https://github.com/SajidMahyo/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Installer Homebrew si nécessaire
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Installer just
brew install just

# Installation complète
just install
```

## Commandes

| Commande | Description |
|----------|-------------|
| `just install` | Installation complète (brew + link + macos) |
| `just brew` | Installe les packages Homebrew |
| `just link` | Crée les symlinks des configs |
| `just macos` | Applique les préférences macOS |
| `just backup` | Sauvegarde les configs existantes |
| `just diff` | Affiche les différences |

## Contenu

### Packages Homebrew

- **CLI** : just, starship, pyenv-virtualenv, uv, docker, colima, tfenv, tflint, yamlfmt
- **Apps** : ghostty, maccy, google-cloud-sdk

### Configs

- `zshrc` : Configuration Zsh avec Oh-My-Zsh
- `starship.toml` : Prompt Starship (Catppuccin Mocha Powerline)
- `ghostty/config` : Terminal Ghostty
- `gitconfig` : Configuration Git

### Préférences macOS

- **Finder** : fichiers cachés, extensions, barre de statut/chemin, dossiers en premier
- **Dock** : auto-hide, taille 48px, pas d'apps récentes
