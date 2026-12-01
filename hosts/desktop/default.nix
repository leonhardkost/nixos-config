{
  imports = [
    ./hardware-configuration.nix
  ];

  nix-leonhard.audio.enable = true;
  nix-leonhard.graphical.enable = true;
  nix-leonhard.graphical.games.enable = true;
  nix-leonhard.neovim.enable = true;

  users.users = {
    leonhard = {
      initialPassword = "leonhard";
      isNormalUser = true;
      extraGroups = [ "wheel" ];
    };
  };

  networking.hostName = "desktop";
}
