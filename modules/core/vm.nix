{ pkgs, ... }:
{
  virtualisation.libvirtd = {
    enable = false;
    qemu = {
      runAsRoot = true;
      swtpm.enable = true;
      package = pkgs.qemu_kvm;
    };
  };

  programs.virt-manager.enable = false;

}
