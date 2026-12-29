{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hyprqt6engine = {
      url = "github:hyprwm/hyprqt6engine";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    dank-calendar = {
      url = "github:/AvengeMedia/dankcalendar";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    antigravity-nix = {
      url = "github:jacopone/antigravity-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # hyprland.url = "github:hyprwm/Hyprland";
    nix-flatpak.url = "github:gmodena/nix-flatpak?ref=latest";
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # dms = {
    #   #url = "path:/home/boris/projects/DankMaterialShell";
    #   # url = "github:borisbabic/DankMaterialShell";
    #   # url = "github:AvengeMedia/DankMaterialShell/pull/2419/head";
    #   url = "github:AvengeMedia/DankMaterialShell";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    dms-plugin-registry = {
      url = "github:AvengeMedia/dms-plugin-registry";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    clutch-notifier = {
      url = "github:borisbabic/clutch-notifier";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # concord-tui = {
    #   url = "github:borisbabic/concord";
    #   inputs.nixpkgs.follows = "nixpkgs";
    #
    # };
  };
  outputs = { self, sops-nix, nix-flatpak, nixpkgs, clutch-notifier, home-manager, hyprqt6engine, nix-index-database, ... }@inputs:
    {
    nixosConfigurations.nixos-legion5 = nixpkgs.lib.nixosSystem {
      specialArgs = {
        inherit inputs;
        userHome = "/home/boris";
      };
      modules = [
        ./configuration.legion5.nix
        sops-nix.nixosModules.sops
        clutch-notifier.nixosModules.default
        home-manager.nixosModules.default
        nix-flatpak.nixosModules.nix-flatpak
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            sharedModules = [
              nix-index-database.homeModules.nix-index
            ];
            users.boris = ./home/boris.nix;
          };
          nixpkgs.overlays = [
            # (final: prev: {
            #   concord-tui = prev.concord-tui.overrideAttrs (old: {
            #       version = "fork-main";
            #       src = prev.fetchFromGitHub {
            #         owner = "borisbabic";
            #         repo = "concord";
            #         tag = "hide";
            #         hash = "sha256-8HqG2kaUP9pld4fDYOv1Y8YPTIdIsK73ElH2+9UyCPM=";
            #       };
            #
            #     });
            # })
            # (final: prev: {
            #     heroic = let noOverride =
            #       prev.lib.versionAtLeast prev.heroic.version "2.22.4";
            #     in
            #     prev.lib.warnIf noOverride ''
            #         heroic >= 2.22.4 is now in nixpkgs, the override can be removed
            #     ''
            #     (if noOverride then
            #       prev.heroic
            #     else
            #       prev.heroic.overrideAttrs (old: {
            #         version = "2.22.4";
            #         src = prev.fetchFromGitHub {
            #           owner = "Heroic-Games-Launcher";
            #           repo = "HeroicGamesLauncher";
            #           tag = "v2.22.4";
            #           hash = "sha256-3P2u2Pzle3KpYPehfJXGrqg3OAxUrTIlUH3yiWBDPpg=";
            #         };
            #       })
            #     );
            #   })
            inputs.antigravity-nix.overlays.default
            # (final: prev: {
            #     lutris-unwrapped = let noOverride =
            #       prev.lib.versionAtLeast prev.lutris-unwrapped.version "0.5.23";
            #     in
            #     prev.lib.warnIf noOverride ''
            #         lutris-unwrapped >= 0.5.23 is now in nixpkgs, the override can be removed
            #     ''
            #     (if noOverride then
            #       prev.lutris-unwrapped
            #     else
            #       prev.lutris-unwrapped.overrideAttrs (old: {
            #         version = "nightly-master";
            #         src = prev.fetchFromGitHub {
            #           owner = "lutris";
            #           repo = "lutris";
            #           rev = "5d873cc11608d46a5b873436639b95d26b3c4ebe";
            #           fetchSubmodules = true;
            #           hash = "sha256-LdgYje8bsmkQu6Qduy+Sf/e1aGdMmci7aCrwYExnDTk=";
            #         };
            #       })
            #     );
            #   })
            (final: prev: {
                chatterino7 = let noOverride =
                  prev.lib.versionAtLeast prev.chatterino7.version "7.5.6";
                in
                prev.lib.warnIf noOverride ''
                    chatterino7 >= 7.5.6 is now in nixpkgs, the override can be removed
                ''
                (if noOverride then
                  prev.chatterino7
                else
                  prev.chatterino7.overrideAttrs (old: {
                    version = "nightly-master";
                    src = prev.fetchFromGitHub {
                      owner = "seventv";
                      repo = "chatterino7";
                      rev = "e4c3787f232e020e1dd26f5751da9f7c4c0070c2";
                      fetchSubmodules = true;
                      hash = "sha256-5YXRnyxO3YM37DBsrs3yDnqQuHQdOHhMJZSPhfH6mQE=";
                    };
                  })
                );
              })
            # (final: prev: {
            #     antigravity-ide = let noOverride =
            #       prev.lib.versionAtLeast prev.antigravity-ide.version "2.5.5";
            #     in
            #     prev.lib.warnIf noOverride ''
            #         antigravity-ide>= 2.5.5 is now in nixpkgs, the override can be removed
            #     ''
            #     (if noOverride then
            #       prev.antigravity-ide
            #     else
            #       prev.antigravity-ide.overrideAttrs (old: {
            #         version = "2.5.5";
            #       })
            #     );
            #   })
            # workaround for issue on unstable
            (_: prev: {
              openldap = prev.openldap.overrideAttrs {
                doCheck = !prev.stdenv.hostPlatform.isi686;
              };
            })
          ];
        }
      ];
    };
  };
}
