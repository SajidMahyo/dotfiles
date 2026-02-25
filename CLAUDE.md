# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a macOS dotfiles repository that manages development environment configuration through symlinks and declarative package management. Documentation is in French.

## Commands

All commands use `just` (a Rust-based task runner):

```bash
just install    # Full installation: brew + link + macos
just brew       # Install Homebrew packages from Brewfile
just link       # Create symlinks for all configs (backs up existing)
just macos      # Apply macOS system preferences
just backup     # Backup current configs to ~/.dotfiles_backup/
just diff       # Show differences between current and managed configs
```

## Architecture

**Symlink-based management:** Configuration files live in this repository and are symlinked to their expected locations:
- `home/zshrc` → `~/.zshrc`
- `home/gitconfig` → `~/.gitconfig`
- `config/starship.toml` → `~/.config/starship.toml`
- `config/ghostty/config` → `~/.config/ghostty/config`

**Key files:**
- `Brewfile` - Declarative Homebrew package list
- `justfile` - Task automation recipes
- `scripts/macos.sh` - macOS system preferences via `defaults write`

## Development Stack

Configured for data engineering and cloud infrastructure work:
- Python (pyenv, virtualenv, uv)
- Terraform (tfenv, tflint)
- Google Cloud SDK
- Docker with Colima
- dbt with project-specific profiles

## Style

Uses Catppuccin Mocha color scheme consistently across Starship prompt and Ghostty terminal.
