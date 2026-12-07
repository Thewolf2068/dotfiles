{ ... }:

{
  cachyos-eac.enable = true;
  services.epic-eac.enable = true;
  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
  };
}
