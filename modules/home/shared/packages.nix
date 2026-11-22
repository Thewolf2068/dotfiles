{ pkgs, ... }:
{
  home.packages = with pkgs; [
    kitty
    fuzzel
    tree
    wl-clipboard
    swaybg
    signal-desktop
    kotofetch
    lswt
    jq
    eza
    playerctl
    wlr-randr
    fzf
    bat
    btop
    cava
    localsend
    networkmanagerapplet
    pavucontrol
    wev
    tealdeer
    killall
    easyeffects
    _1password-gui
    solaar
    keepassxc
    jdk25
    maven
    vscodium-fhs
    clinfo
    android-tools
    oci-cli
    fladder
    devenv
    nautilus
    filezilla
    mame-tools
    ncdu
    deadlock-mod-manager
    igir # Rom library manager
    qbittorrent
    gearlever
    sqlitebrowser

    # Gaming
    supertuxkart
    mangohud
    protonplus
    lutris
    heroic
    prismlauncher
    limo
    # deadlock-mod-manager
    faugus-launcher
    sgdboop
    osu-lazer-bin
    steamtinkerlaunch



    # Kubernetes
    talhelper
    talosctl
    kubectl
    argocd
    velero
  ];

  programs = {
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };

  home.sessionVariables = {
    EDITOR = "nvim";
    GI_TYPELIB_PATH = "${pkgs.playerctl}/lib/girepository-1.0";
  };
}
