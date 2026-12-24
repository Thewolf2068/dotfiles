{ inputs, ... }:
{
  imports = [ inputs.nix-flatpak.homeManagerModules.nix-flatpak ];

  services.flatpak = {
      packages = [
      "org.vinegarhq.Sober"
      "com.valvesoftware.SteamLink"
      "io.github.giantpinkrobots.varia"
      { appId = "io.github.frostlinuxdev.Nadare"; origin = "Nadare"; }
    ];
    remotes = [{
      name = "Nadare";
      location = "https://flatpak.nadare.app";
    }];
  };
}
