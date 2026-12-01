{
  config,
  ...
}:
{
  programs.steam = {
    enable = config.nix-leonhard.graphical.enable && config.nix-leonhard.graphical.games.enable;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    localNetworkGameTransfers.openFirewall = true;
  };
}
