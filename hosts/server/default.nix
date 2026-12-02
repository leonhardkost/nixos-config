{
  config,
  lib,
  ...
}:
let
  domain = config.nix-leonhard.domain;
in
{
  imports = [
    ./hardware-configuration.nix
    ./secrets
    ./dyndns
    ./gitea.nix
    ./vaultwarden.nix
  ];

  options.nix-leonhard = with lib.types; {
    domain = lib.mkOption {
      type = str;
      default = "";
      description = "Domain of the device.";
    };
    publicKeys = lib.mkOption {
      type = listOf str;
      default = [ ];
      description = "Public keys for ssh login.";
    };
  };

  config = {
    nix-leonhard.neovim.enable = true;

    users.users.leonhard = {
      initialPassword = "leonhard";
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      openssh.authorizedKeys.keys = config.nix-leonhard.publicKeys;
    };

    networking = {
      hostName = "server";
      firewall.enable = false;
      interfaces.eno1 = {
        ipv4.addresses = [
          {
            address = "192.168.178.210";
            prefixLength = 24;
          }
        ];
      };
      defaultGateway = {
        address = "192.168.178.1";
        interface = "eno1";
      };
      nameservers = [
        "1.1.1.1"
        "8.8.8.8"
      ];
    };

    services.openssh = {
      enable = true;
      ports = [ 5432 ];
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
      };
    };

    security.acme = {
      acceptTerms = true;
      defaults.email = "admin@${domain}";
      defaults.webroot = "/var/lib/acme/acme-challenge/";
      certs.${domain} = {
        group = config.services.nginx.group;
      };
    };

    services.nginx = {
      enable = true;

      virtualHosts.${domain} = {
        forceSSL = true;
        useACMEHost = domain;
        locations."/.well-known/".root = config.security.acme.defaults.webroot;
      };
    };
  };
}
