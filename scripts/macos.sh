#!/bin/bash
# macOS preferences

echo "Configuration des préférences macOS..."

# Fermer les préférences système pour éviter les conflits
osascript -e 'tell application "System Preferences" to quit'

# ══════════════════════════════════════════════════════════════════════════════
# Finder
# ══════════════════════════════════════════════════════════════════════════════

# Afficher les fichiers cachés
defaults write com.apple.finder AppleShowAllFiles -bool true

# Afficher les extensions de fichiers
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Afficher la barre de statut
defaults write com.apple.finder ShowStatusBar -bool true

# Afficher la barre de chemin
defaults write com.apple.finder ShowPathbar -bool true

# Dossiers en premier dans le tri
defaults write com.apple.finder _FXSortFoldersFirst -bool true

# Recherche dans le dossier courant par défaut
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"

# Pas de .DS_Store sur les disques réseau et USB
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# ══════════════════════════════════════════════════════════════════════════════
# Dock
# ══════════════════════════════════════════════════════════════════════════════

# Taille des icônes
defaults write com.apple.dock tilesize -int 48

# Masquage automatique
defaults write com.apple.dock autohide -bool true

# Délai d'apparition instantané
defaults write com.apple.dock autohide-delay -float 0

# Animation rapide
defaults write com.apple.dock autohide-time-modifier -float 0.3

# Cacher les apps récentes
defaults write com.apple.dock show-recents -bool false

# Ne pas réorganiser les Spaces automatiquement
defaults write com.apple.dock mru-spaces -bool false

# ══════════════════════════════════════════════════════════════════════════════
# Applications au démarrage
# ══════════════════════════════════════════════════════════════════════════════

# Karabiner-Elements
osascript -e 'tell application "System Events" to make login item at end with properties {path:"/Applications/Karabiner-Elements.app", hidden:true}'

# ══════════════════════════════════════════════════════════════════════════════
# Appliquer les changements
# ══════════════════════════════════════════════════════════════════════════════

killall Finder
killall Dock

echo "Préférences macOS appliquées."
