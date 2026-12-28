> [!warning]
> This is my personal setup, tailored to my needs — feel free to open an issue with suggestions or problems.

<div align="center">
  <h1>❄️ itsnixos-btw</h1>
  <p>A minimal, reproducible, pure NixOS configuration managed with Flakes</p>
</div>
<p align="center">
  <a href="https://nixos.org/">
    <img src="https://img.shields.io/badge/NixOS-unstable-informational.svg?style=for-the-badge&logo=nixos&color=F2CDCD&logoColor=D9E0EE&labelColor=302D41">
  </a>
</p>

### Screenshot

<img width="1920" height="1080" alt="Image" src="https://github.com/user-attachments/assets/bc4a9dd8-580b-4e5e-a319-a1a708ddf4b1" />

---

### Setup

| **Category** | **Choice** |
| --- | --- |
| **OS** | NixOS Unstable (Wayland, Flakes, no Home Manager) |
| **Window Manager** | MangoWM (`mangowm/mango`) + `swaylock-effects` |
| **Display Manager** | `greetd` + `tuigreet` |
| **Shell** | Nushell (default) + Bash |
| **Terminal** | `kitty` |
| **Editor** | Neovim (`nvf`) + Zed |
| **File Manager** | `yazi` (`git`, `omni-trash`) |
| **File Picker** | `luciole` (XDG portal) |
| **Video Player** | `mpv` |
| **Image Viewer** | `imv` |
| **File Sharing** | `localsend` |
| **Recording** | OBS Studio (virtual camera + plugins) |
| **System Monitor** | `btop` |
| **Theme** | `adw-gtk3-dark` · `Papirus-Dark` · `Bibata-Modern-Classic` · `adwaita-dark` (Qt) |

### Structure

```text
.
├── flake.nix
├── nixos-btw/            # Host config, hardware-configuration.nix, packages.nix
├── modules/
│   ├── system/           # base, boot, hardware, networking, nix, user, vm
│   ├── desktop/          # mangowm, media, theme
│   ├── shell/            # bash, nushell, yazi
│   ├── editor/           # nvf (Neovim)
│   └── dev/              # nix, nodejs, python, rust, mysql/mariadb, git & cli tools
└── config/               # btop, fastfetch, kitty, mango, zed
```

### Usage

```sh
# Using nh (configured in modules/system/nix.nix)
nh os switch
nh os boot

# Or directly
sudo nixos-rebuild switch --flake .#nixos-btw
```