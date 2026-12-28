{ ... }:
{
  imports = [
    ./hardware-configuration.nix
    ./packages.nix

    ../modules/system
    ../modules/desktop
    ../modules/shell
    ../modules/editor/nvf.nix
    ../modules/dev
  ];

  environment.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };

  time.timeZone = "Asia/Karachi";
  system.stateVersion = "26.11";
}
