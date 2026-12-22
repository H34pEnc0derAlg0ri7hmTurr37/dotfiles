# dotfiles

Arch config using Hyprland. This config was written by hand in lua.

![Tiled windows: fastfetch, VS Code and file manager](assets/tiling.png)
![Empty desktop with waybar](assets/desktop.png)

## About

This repository represents a big step in my journey from using Windows to doing things myself with Linux.  
  
Like most people, I started out in computer science on a Windows laptop. My first contact with Linux was through WSL. I quickly moved to a Windows/Ultramarine dual boot, but I wasn't satisfied with it, so I switched my laptop fully to Debian.  
  
A few months later, I changed computers, and it was time for Arch Linux. My first config was made with the help of AI, but that didn't feel right: why use Arch if the AI does the work for me? So here we are: this is my humble configuration, written by hand, with some help from AI for the CSS (I don't like CSS much).  

## What's inside

```
dotfiles/
├── assets/
│   ├── desktop.png
│   └── tiling.png
├── bash/
│   └── .bashrc
├── fastfetch/
│   └── .config/fastfetch/
│       └── config.jsonc
├── hypr/
│   └── .config/hypr/
│       ├── conf/
│       │   ├── animation.lua
│       │   ├── binds.lua
│       │   ├── env.lua
│       │   ├── looks.lua
│       │   ├── monitors.lua
│       │   ├── programs.lua
│       │   └── workspaces.lua
│       ├── hyprland.lua
│       ├── hyprlock.conf
│       └── hyprpaper.conf
├── kitty/
│   └── .config/kitty/
│       └── kitty.conf
├── mako/
│   └── .config/mako/
│       └── config
├── waybar/
│   └── .config/waybar/
│       ├── config.jsonc
│       └── style.css
├── wofi/
│   └── .config/wofi/
│       ├── config
│       └── style.css
├── .gitignore
└── README.md
```

## Dependencies

```bash
sudo pacman -S --needed hyprland hyprlock hyprpaper waybar wofi mako kitty \
  fastfetch git stow grim slurp brightnessctl playerctl wireplumber
```

## Install

1. Back up your current configs (Stow won't overwrite existing files)
2. Clone the repository into your home directory:
   ```bash
   git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles
   ```
3. Create the symlinks:
   ```bash
   cd ~/dotfiles
   stow bash fastfetch hypr kitty mako waybar wofi
   ```
4. Adapt these files to your setup:
   - `monitors.lua`: your screens
   - `workspaces.lua`: key names are for an AZERTY keyboard
   - `hyprpaper.conf` and `hyprlock.conf`: wallpaper path (not included)

## Keybindings

| Keys | Action |
|---|---|
| `SUPER + Return` | Terminal |
| `SUPER + D` | App launcher |
| `SUPER + E` | File manager |
| `SUPER + B` | Browser |
| `SUPER + Q` | Close window |
| `SUPER + F` / `V` | Fullscreen / toggle floating |
| `SUPER + arrows` | Move focus |
| `SUPER + SHIFT + arrows` | Move window |
| `SUPER + 1-0` | Switch workspace |
| `SUPER + SHIFT + 1-0` | Move window to workspace |
| `SUPER + L` | Lock |
| `SUPER + SHIFT + M` | Exit Hyprland |
| `Print` | Screenshot (select an area) |