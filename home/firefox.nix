{
  config,
  pkgs,
  ...
}:
{
  programs.firefox = {
    enable = config.nix-leonhard.graphical.enable;

    policies = {
      AppAutoUpdate = false;
      BackgroundAppUpdate = false;

      DisableFirefoxStudies = true;
      DisableFirefoxAccounts = true;
      DisableFirefoxScreenshots = true;
      DisableForgetButton = true;
      DisableMasterPasswordCreation = true;
      DisableProfileImport = true;
      DisableProfileRefresh = true;
      DisableSetDesktopBackground = true;
      DisableTelemetry = true;
      DisableFormHistory = true;
      DisablePasswordReveal = true;

      OfferToSaveLogins = false;

      ExtensionSettings =
        let
          moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
        in
        {
          "uBlock0@raymondhill.net" = {
            install_url = moz "ublock-origin";
            installation_mode = "force_installed";
            updates_disabled = true;
          };
        };
    };

    profiles.default = {
      containers = {
        watching = {
          color = "purple";
          icon = "chill";
          id = 1;
        };
        htb = {
          color = "green";
          icon = "fingerprint";
          id = 2;
        };
      };

      search = {
        default = "google";
        privateDefault = "google";

        engines = {
          "Nix Options" = {
            definedAliases = [ "@no" ];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            urls = [ { template = "https://search.nixos.org/options?channel=unstable&query={searchTerms}"; } ];
          };
          "Nix Packages" = {
            definedAliases = [ "@np" ];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            urls = [ { template = "https://search.nixos.org/packages?channel=unstable&query={searchTerms}"; } ];
          };
          "NixOS Wiki" = {
            definedAliases = [ "@nw" ];
            icon = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
            urls = [ { template = "https://wiki.nixos.org/w/index.php?search={searchTerms}"; } ];
          };
        };

        order = [
          "google"
          "Nix Options"
          "Nix Packages"
          "NixOS Wiki"
        ];
      };

      settings = {
        "sidebar.verticalTabs" = true;
        "browser.newtabpage.activity-stream.feeds.topsites" = false;
        "browser.newtabpage.activity-stream.widgets.enabled" = false;
        "browser.toolbars.bookmarks.visibility" = "newtab";
        "browser.startup.page" = 3;
      };
    };
  };
}
