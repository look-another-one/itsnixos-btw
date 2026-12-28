{ ... }:
{
  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
  };
  networking.hostName = "nixos-btw";
  systemd.services.NetworkManager-wait-online.enable = false;
  networking.wireless.iwd.enable = true;
}
