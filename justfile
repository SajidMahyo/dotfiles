# Dotfiles - Justfile
# ══════════════════════════════════════════════════════════════════════════════

set shell := ["zsh", "-c"]

dotfiles := env_var("HOME") / "dotfiles"

# Affiche les commandes disponibles
default:
    @just --list

# Installation complète
install: brew link macos
    @echo "Installation terminée."

# Installe les packages Homebrew
brew:
    @echo "Installation des packages Homebrew..."
    brew bundle --file={{dotfiles}}/Brewfile

# Crée les symlinks des configs
link: backup
    @echo "Création des symlinks..."
    ln -sf {{dotfiles}}/home/zshrc ~/.zshrc
    ln -sf {{dotfiles}}/home/gitconfig ~/.gitconfig
    ln -sf {{dotfiles}}/config/starship.toml ~/.config/starship.toml
    mkdir -p ~/.config/ghostty
    ln -sf {{dotfiles}}/config/ghostty/config ~/.config/ghostty/config
    mkdir -p ~/.config/karabiner
    ln -sf {{dotfiles}}/config/karabiner/karabiner.json ~/.config/karabiner/karabiner.json
    @echo "Symlinks créés."

# Applique les préférences macOS
macos:
    @echo "Application des préférences macOS..."
    chmod +x {{dotfiles}}/scripts/macos.sh
    {{dotfiles}}/scripts/macos.sh

# Sauvegarde les configs existantes
backup:
    @echo "Sauvegarde des configs existantes..."
    mkdir -p ~/.dotfiles_backup
    [ -f ~/.zshrc ] && [ ! -L ~/.zshrc ] && cp ~/.zshrc ~/.dotfiles_backup/zshrc.backup || true
    [ -f ~/.gitconfig ] && [ ! -L ~/.gitconfig ] && cp ~/.gitconfig ~/.dotfiles_backup/gitconfig.backup || true
    [ -f ~/.config/starship.toml ] && [ ! -L ~/.config/starship.toml ] && cp ~/.config/starship.toml ~/.dotfiles_backup/starship.toml.backup || true
    [ -f ~/.config/karabiner/karabiner.json ] && [ ! -L ~/.config/karabiner/karabiner.json ] && cp ~/.config/karabiner/karabiner.json ~/.dotfiles_backup/karabiner.json.backup || true
    @echo "Backup terminé dans ~/.dotfiles_backup/"

# Met à jour le repo avec les configs actuelles (si modifiées via symlinks)
save:
    @echo "Les configs sont déjà synchronisées via symlinks."
    cd {{dotfiles}} && git status

# Affiche les différences entre les configs
diff:
    @echo "Différences zshrc:"
    -diff ~/.zshrc {{dotfiles}}/home/zshrc || true
    @echo "\nDifférences gitconfig:"
    -diff ~/.gitconfig {{dotfiles}}/home/gitconfig || true
    @echo "\nDifférences starship:"
    -diff ~/.config/starship.toml {{dotfiles}}/config/starship.toml || true
