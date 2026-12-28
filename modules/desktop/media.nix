{ inputs, pkgs, ... }:
{
  imports = [ inputs.luciole.nixosModules.default ];

  environment.systemPackages = with pkgs; [
    imv
    mpv
    brave-origin
  ];

  xdg.mime.defaultApplications = {
    "image/png" = [ "imv.desktop" ];
    "image/jpeg" = [ "imv.desktop" ];
    "video/mp4" = [ "mpv.desktop" ];
    "video/x-matroska" = [ "mpv.desktop" ];
  };

  programs.localsend = {
    enable = true;
    openFirewall = true;
  };

  programs.luciole.enable = true;

  programs.obs-studio = {
    enable = true;
    enableVirtualCamera = true;
    plugins = [
      pkgs.obs-studio-plugins.obs-backgroundremoval
      pkgs.obs-studio-plugins.obs-vkcapture
      pkgs.obs-studio-plugins.obs-source-record
      pkgs.obs-studio-plugins.obs-shaderfilter
    ];
  };
}
