{ pkgs, ... }:
{
  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };
  environment.systemPackages = with pkgs; [
    wireplumber
  ];

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = false;
  };

  # Battery
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  # Graphics
  hardware.graphics = {
    enable = true;
  };
  boot.initrd.kernelModules = [ "amdgpu" ];
}
