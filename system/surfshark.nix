{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.services.surfshark;
in
{
  options.services.surfshark = {
    enable = lib.mkEnableOption "Surfshark VPN client";
    package = lib.mkPackageOption pkgs "surfshark" { };
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = [ cfg.package ];

    # The app uses NetworkManager for connectivity checks and VPN connections
    networking.networkmanager.enable = lib.mkDefault true;

    # Provides the unit files; NixOS ignores [Install], so wantedBy is needed
    systemd.packages = [ cfg.package ];
    systemd.user.services.surfsharkd.wantedBy = [ "default.target" ];
    systemd.services.surfsharkd2.wantedBy = [ "multi-user.target" ];
  };
}
