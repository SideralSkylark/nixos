# NixOS Configuration

A modular NixOS and Home Manager configuration.

---

## Architecture

### System Roles (`modules/role/`)
Hosts select from reusable roles to ensure lean installations:
- **dev**: Docker, build tools, and essential CLI utilities.
- **gaming**: Steam, Heroic, Lutris, and performance optimizations.
- **bluetooth**: Bluetooth stack and management tools.
- **printing**: CUPS with HP/Epson drivers and SANE scanning.

### User Layers (`home/`)
- **Core** (`skylark.nix`): CLI tools, Git, Starship, theming and XDG directories.
- **Desktop**: MangoWM, Alacritty and mpv configuration.
- **Nixvim**: Modular Neovim configuration.
- **Standalone**: Fedora-only tools and shell integration.

### Standalone Home Manager (Fedora)

Home Manager leaves `~/.bashrc` alone and adds `~/.bashrc.d/nix.sh`.
System services and Thunar come from Fedora:

```bash
sudo dnf install dconf greetd thunar thunar-archive-plugin thunar-volman \
  engrampa gvfs gvfs-mtp tumbler ffmpegthumbnailer 7zip zip unzip unar
sudo systemctl enable --force greetd
sudo systemctl set-default graphical.target
```

First run, then later switches:

```bash
nix run home-manager -- switch --flake .#skylark
home-manager switch --flake .#skylark
```

Run the GPU setup command that Home Manager prints, if it asks.
---

## Key Features

- **Unified Shell**: **Noctalia** consolidates the bar, notification daemon, and app launcher into a single configurable layer, cutting down on the number of moving parts compared to a Waybar/Dunst/Fuzzel setup.
- **Terminal**: **Alacritty** is the primary terminal, configured via `dotfiles/alacritty`.
- **Declarative Editor**: Neovim is configured via **nixvim**, split into logical modules (`plugins.nix`, `lsp.nix`, etc.).
- **Hybrid Configuration**: Core system state is managed by Nix, while specific application styles (Noctalia config, Mango config) are symlinked from `dotfiles/` for portability.
- **Boot Management**:
  - **laptop**: Uses `systemd-boot` with EFI variable modifications disabled to coexist with external bootloaders.
  - **nixos**: Standard `systemd-boot` with full EFI management.

---

## Directory Structure

```text
.
├── flake.nix             # Flake entry point and host definitions
├── hosts/                # Machine-specific configurations
├── modules/              # NixOS system-level modules (roles, services, system)
├── home/                 # Home Manager modules (nixvim, noctalia, standalone)
├── dotfiles/             # External configs symlinked via Home Manager (fastfetch, alacritty, hyprland, mango, noctalia, wallpapers)
└── assets/               # Screenshots
```

---

## Installation & Usage

### NixOS
```bash
sudo nixos-rebuild switch --flake .#<hostname>
```

### Standalone Home Manager
```bash
home-manager switch --flake .#skylark
```

---

## Screenshots

### Desktop
![Desktop](assets/screenshots/desktop.png)

### Terminal
![Terminal](assets/screenshots/fetch.png)

### Editor
![Editor](assets/screenshots/editor.png)

