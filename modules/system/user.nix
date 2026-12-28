{ pkgs, ... }:
{
  users.users.humenbeing = {
    isNormalUser = true;
    description = "its nixos";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.nushell;
  };
}
