{ inputs, pkgs, ... }:
{
  programs.dux-shell = {
    enable = true;
    package = inputs.dms.packages.${pkgs.stdenv.hostPlatform.system}.default;
    systemd.enable = false;
  };
}