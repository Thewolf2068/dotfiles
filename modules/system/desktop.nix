{ inputs, pkgs, ... }:
{
  imports = [ inputs.umbriel.nixosModules.default ];

  environment.pathsToLink = [ "/libexec" ];
  services.xserver.enable = true;

  services.gnome.gnome-keyring.enable = true;
  security.pam.services.sddm.enableGnomeKeyring = true;
  security.polkit.enable = true;

  programs = {
    sway.enable = true;
    umbriel.enable = true;
    hyprland.enable = true;
  };



  xdg.portal = {
    enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-wlr
    ];
    config = {
      common.default = [ "gtk" ];
      sway = {
        default = [ "gtk" ];
        "org.freedesktop.impl.portal.ScreenCast" = [ "wlr" ];
        "org.freedesktop.impl.portal.Screenshot" = [ "wlr" ];
        "org.freedesktop.impl.portal.Secret" = [ "gnome-keyring" ];
      };
    };
    wlr.enable = true;
  };

  services.displayManager = {
    sddm = {
      enable = true;
      theme = "sddm-astronaut-theme";
      package = pkgs.kdePackages.sddm;
      extraPackages = with pkgs; [ kdePackages.qtmultimedia ];
    };
    defaultSession = "sway";
  };

  environment.systemPackages = [
    (pkgs.sddm-astronaut.override {
      embeddedTheme = "japanese_aesthetic";
    })
  ];

  fonts.fontconfig.localConf = ''
    <?xml version="1.0"?>
    <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
    <fontconfig>
      <dir>/run/current-system/sw/share/sddm/themes/sddm-astronaut-theme/Fonts</dir>
    </fontconfig>
  '';

  services.xserver.xkb = {
    layout = "us";
    variant = "alt-intl";
  };


  services.printing.enable = true;
}
