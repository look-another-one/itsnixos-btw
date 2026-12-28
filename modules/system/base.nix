{ pkgs, ... }:
{
  services.udisks2.enable = true;

  # Printing
  services.printing = {
    enable = true;
    startWhenNeeded = true;
    drivers = [
      pkgs.hplip
    ];
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;

  environment.systemPackages = with pkgs; [
    cryptsetup
    bat
    aria2
    zip
    unzip
  ];

  services.gvfs.enable = true;

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts-color-emoji
  ];

}
