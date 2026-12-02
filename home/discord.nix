{
  config,
  ...
}:
let
  graphics = config.nix-leonhard.graphical;
in
{
  programs.discord.enable = graphics.enable && graphics.games.enable;
}
