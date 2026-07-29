# Arch Linux (WSL2) Bash Setup

My personal bash configuration focused on a clean, modern, and highly usable terminal experience under Arch Linux on WSL2 (Windows 11).

## Features

- **ble.sh** — fish-like autosuggestions + syntax highlighting
- **eza** — modern `ls` with icons and git status
- **bat** — syntax-highlighted `cat`
- **zoxide** — smart directory jumping (`z`)
- **starship** — fast, informative prompt
- **fastfetch** — system info on shell start
- Improved history (larger, shared across sessions, timestamps)
- Useful aliases and custom helper functions
- WSL-specific: starts in `/mnt/d` when launching into home

## Prerequisites

- Arch Linux (tested on WSL2)
- A **Nerd Font** installed on the Windows side and selected in Windows Terminal

### Recommended Font
**ProggyClean Nerd Font** (or any Nerd Font you prefer)

Download from: https://www.nerdfonts.com/font-downloads

After installing the font on Windows, set it as the font face in your Windows Terminal Arch profile.

## Installation

### 1. Install required packages

```bash
sudo pacman -S eza bat zoxide starship fastfetch ripgrep fd git
