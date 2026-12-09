{ pkgs, ... }:

{
  networking = {
    nameservers = [
      "1.1.1.1"
    ];
    networkmanager = {
      enable = true;
      plugins = with pkgs; [
        networkmanager-openvpn
      ];
    };
  };

  networking.firewall.trustedInterfaces = [ "virbr0" ];

  environment.systemPackages = with pkgs; [
    networkmanagerapplet
  ];

}
