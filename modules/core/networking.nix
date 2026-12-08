{ ... }:
{
  networking.stevenblack = {
    enable = true;
    block = [ "porn" ];
  };
  networking.networkmanager.enable = true;
  networking.hostName = "nixos-btw";
  services.openssh = {
    enable = true;
    startWhenNeeded = true;
  };
  systemd.services.NetworkManager-wait-online.enable = false;
}
