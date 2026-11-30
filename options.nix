{
  lib,
  ...
}:
{
  options.nix-leonhard = {
    audio.enable = lib.mkEnableOption "audio functionality and programs";
    graphical.enable = lib.mkEnableOption "GUI features and programs";
    neovim.enable = lib.mkEnableOption "neovim";
  };
}
