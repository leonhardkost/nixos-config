{
  config,
  ...
}:
let
  graphics = config.nix-leonhard.graphical;
in
{
  programs.steam = {
    enable = graphics.enable && graphics.games.enable;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };
}
