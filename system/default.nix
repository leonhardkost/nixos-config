{
  self,
  config,
  pkgs,
  ...
}:
{
  imports = [
    ../options.nix

    ./fish.nix
    ./niri.nix
    ./ly.nix
    ./nix.nix
    ./pipewire.nix
    ./steam.nix

    # Surfshark is not yet upstreamed to nixpkgs.
    ./surfshark.nix
  ];

  services.surfshark = {
    enable = config.nix-leonhard.graphical.enable;
    package = self.packages.${pkgs.stdenv.hostPlatform.system}.surfshark;
  };

  environment.systemPackages = with pkgs; [
    wget
  ];

  nixpkgs.config.allowUnfree = true;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.systemd-boot.configurationLimit = 10;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use latest kernel.
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "de_DE.UTF-8";
    LC_IDENTIFICATION = "de_DE.UTF-8";
    LC_MEASUREMENT = "de_DE.UTF-8";
    LC_MONETARY = "de_DE.UTF-8";
    LC_NAME = "de_DE.UTF-8";
    LC_NUMERIC = "de_DE.UTF-8";
    LC_PAPER = "de_DE.UTF-8";
    LC_TELEPHONE = "de_DE.UTF-8";
    LC_TIME = "de_DE.UTF-8";
  };

  # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
  system.stateVersion = "26.11";
}
