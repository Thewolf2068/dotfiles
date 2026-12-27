{ pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
      ../../modules/system/common.nix
      ../../modules/system/networking.nix
      ../../modules/system/keyd.nix
      ../../modules/system/audio.nix
      ../../modules/system/desktop.nix
      ../../modules/system/locale.nix
      ../../modules/system/users.nix
      ../../modules/system/fonts.nix
      ../../modules/system/gaming.nix
      ../../modules/system/packages.nix
      ../../modules/system/virtualization.nix
      ../../modules/system/amd.nix
      ../../modules/system/ollama.nix
      ../../modules/system/appimage.nix
      ../../modules/system/cachyos-eac.nix
      ../../modules/system/deadlock-ingest.nix
  ];





  networking.hostName = "desktopofmiquella";


  system.stateVersion = "26.05";
}
