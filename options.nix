{
  lib,
  ...
}:
{
  options.nix-leonhard = {
    audio.enable = lib.mkEnableOption "audio functionality and programs";
    graphical = {
      enable = lib.mkEnableOption "GUI features and programs";
      games.enable = lib.mkEnableOption "games";
    };
    neovim.enable = lib.mkEnableOption "neovim";
  };
}
