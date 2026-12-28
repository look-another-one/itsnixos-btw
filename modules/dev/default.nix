{ pkgs, lib, ... }:
{
  environment.systemPackages = with pkgs; [
    # Nix
    nixd
    nixfmt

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

  # Docker, rootless (manual start). Includes compose and buildx.
  virtualisation.docker.rootless = {
    enable = true;
    setSocketVariable = true;
  };
  systemd.user.services.docker.wantedBy = lib.mkForce [ ];
}
