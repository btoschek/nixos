{
  inputs,
  den,
  ...
}: {
  den.aspects.desktop-todo.homeManager = {pkgs, ...}: {
    home.packages = [
      inputs.floorp.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    programs.floorp = {
      enable = true;

      # Implemented based on suggestions from: https://wiki.kairaven.de/open/app/firefox
      profiles."custom" = {
        search = {
          default = "ddg";
          force = true;
          engines = {
            nix-packages = {
              name = "Nix Packages";
              urls = [
                {
                  template = "https://search.nixos.org/packages";
                  params = [
                    {
                      name = "type";
                      value = "packages";
                    }
                    {
                      name = "query";
                      value = "{searchTerms}";
                    }
                  ];
                }
              ];
            };

            nixos-wiki = {
              name = "NixOS Wiki";
              urls = [{template = "https://wiki.nixos.org/w/index.php?search={searchTerms}";}];
              iconMapObj."16" = "https://wiki.nixos.org/favicon.ico";
              definedAliases = ["@nw"];
            };
          };
        };

        settings = {
          "browser.startup.homepage" = "https://homelab.btoschek.org";

          "app.update.auto" = false;
          "browser.aboutConfig.showWarning" = false;

          "browser.link.open_newwindow" = 1; # Open links in current tab
          "browser.link.open_newwindow.restriction" = 0;
          "browser.link.open_newwindow.disabled_in_fullscreen" = true;

          # Don't preload tabs in the background when hovered over
          "browser.tabs.remote.warmup.enabled" = false;
          "browser.tabs.remote.warmup.maxTabs" = 0;

          "browser.tabs.allowTabDetach" = false;
          "browser.tabs.closeWindowWithLastTab" = false;

          # Tab environments (tab-to-tab segregation)
          "privacy.userContext.enabled" = true;
          "privacy.userContext.ui.enabled" = true;
          "privacy.userContext.newTabContainerOnLeftClick.enabled" = true;

          # Side-channel attacks
          "browser.tabs.remote.subframesPreferUsed" = false; # TODO: Check

          # Anonymisation TODO: Check
          "browser.search.region" = "US";
          "privacy.spoof_english" = 2;
          "intl.accept_languages" = "en-US, en";
          "intl.locale.requested" = "en-US";
          "intl.multilingual.downloadEnabled" = false;
          "intl.multilingual.enabled" = false;
          "intl.multilingual.liveReload" = false;
        };

        containers = {};

        #extensions = {
        #  #packages = with pkgs.nur.repos.rycee.firefox-addons; [
        #  #  ublock-origin
        #  #];

        #  settings = {
        #    "uBlock@raymondhill.net".settings = {
        #      selectedFilterLists = [
        #        "ublock-filters"
        #        "ublock-badware"
        #        "ublock-privacy"
        #        #"ublock-unbreak"
        #        #"ublock-quick-fixes"
        #      ];
        #    };
        #  };
        #};
      };

      policies = {
        DisableFirefoxAccounts = true;

        BlockAboutProfiles = true;
        DisableProfileImport = true;
        DisableProfileRefresh = true;
      };
    };
  };
}
