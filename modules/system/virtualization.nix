{ pkgs, ... }:
{
  virtualisation = {
    libvirtd.enable = true;
    podman = {
      enable = true;
      dockerCompat = true;
    };
  };

  programs.virt-manager.enable = true;


  environment.systemPackages = with pkgs; [ 
    dnsmasq 
    distrobox
  ];

}
