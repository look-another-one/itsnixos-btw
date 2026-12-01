{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
      rustc
      cargo
      rustfmt
      clippy
      gcc
      pkg-config
      rust-analyzer
    ];
}
