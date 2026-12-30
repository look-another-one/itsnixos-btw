{ pkgs, lib, ... }:
{
  imports = [ ./nvf.nix ];
  environment.systemPackages = with pkgs; [
    # Nix
    nixd
    nixfmt-tree

    # Python
    python314
    uv
    ruff
    ty

    # Rust
    rustc
    cargo
    rustfmt
    clippy
    gcc
    pkg-config
    rust-analyzer

    # Git
    gitcomet
    git
    lazygit

    # Tools
    jq
    ripgrep
    opencode
  ];

  # MySQL / MariaDB (manual start)
  services.mysql = {
    enable = true;
    package = pkgs.mariadb;
  };
  systemd.services.mysql.wantedBy = lib.mkForce [ ];

  systemd.tmpfiles.rules = [
    "L+ /home/humenbeing/.config/zed - - - - /home/humenbeing/itsnixos-btw/config/zed"
  ];
  
}
