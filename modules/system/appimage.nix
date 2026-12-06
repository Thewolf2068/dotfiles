{ pkgs, ... }:

{
  programs.appimage = {
    enable = true;
    binfmt = true;

    package = pkgs.appimage-run.override {
      extraPkgs = pkgs: [
        pkgs.gtk4
        pkgs.glib
        pkgs.gobject-introspection
        pkgs.gdk-pixbuf
        pkgs.pango
        pkgs.cairo

        (pkgs.python3.withPackages (python-pkgs: [
          python-pkgs.pygobject3
        ]))
      ];
    };
  };
}
