{
  config,
  ...
}:
let
  graphics = config.nix-leonhard.graphical;
in
{
  programs.vesktop = {
    enable = graphics.enable && graphics.games.enable;
    settings = {
      minimizeToTray = true;
      webRTCIPHandlingPolicy = "default_public_and_private_interfaces";
    };
  };
}
