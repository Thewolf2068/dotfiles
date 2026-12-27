{ config, ... }:
{
  services.deadlock-api-ingest = {
    enable = true;
    user = "malenia";
    group = "users";
  };
  environment.systemPackages = [ config.services.deadlock-api-ingest.package ];
}
