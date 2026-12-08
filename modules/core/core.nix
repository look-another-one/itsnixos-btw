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

  environment.systemPackages = with pkgs; [
    cryptsetup
    neovim
    git
    bat
    aria2
    zip
  ];

  services.gvfs.enable = true;
  
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    noto-fonts-color-emoji
  ];

}
