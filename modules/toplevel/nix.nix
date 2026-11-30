{
    inputs,
    ...
}:
{
    unify = {
        nixos =
            {
                hostConfig,
                pkgs,
                ...
            }:
            {
                nixpkgs = {
                    config.allowUnfree = true;
                    overlays = [
                        inputs.vpkgs.overlays.default
                        inputs.vpkgs.overlays.vpkgsUnstable
                    ];
                };

                nix = {
                    package = pkgs.nixVersions.latest;

                    gc.automatic = false; # because nh
                    optimise.automatic = false; # because nh

                    settings = {
                        # Enable flakes and new 'nix' command
                        experimental-features = [
                            "nix-command"
                            "flakes"
                            "pipe-operators"
                        ];

                        # Add myself to the trusted users
                        trusted-users = [ hostConfig.username ];

                        extra-substituters = [
                            "https://vortriz.cachix.org?priority=41"
                            "https://cache.manic.systems?priority=42"
                            "https://niri-nix.cachix.org?priority=43"
                        ];
                        extra-trusted-public-keys = [
                            "vortriz.cachix.org-1:j+5MefZe7ymiJVrFW7kgX0maoW/QwxN3EQnDrmd1v2I="
                            "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
                            "niri-nix.cachix.org-1:SvFtqpDcf7Sm1SMJdby1/+Y+6f3Yt3/3PMcSTKPJNJ0="
                        ];

                        warn-dirty = false;
                        use-xdg-base-directories = true;
                    };
                    channel.enable = false;

                    registry.nixpkgs.flake = inputs.nixpkgs;

                    # To make sure that old nix commands use the same nixpkgs as the flake
                    nixPath = [ "nixpkgs=flake:nixpkgs" ];

                    # Opinionated: make flake registry and nix path match flake inputs (add more inputs if needed)
                    # registry = lib.mapAttrs (_: flake: {inherit flake;}) flakeInputs;
                    # nixPath = lib.mapAttrsToList (n: _: "${n}=flake:${n}") flakeInputs;
                };
            };

        home = {
            # nh
            programs.nh = {
                enable = true;

                clean = {
                    enable = true;

                    extraArgs = "--keep 4 --keep-one --cross-filesystems --optimise";
                };
            };

            # nix-index
            imports = [
                inputs.nix-index-database.homeModules.nix-index
            ];

            programs.nix-index.enable = true;
            programs.nix-index-database.comma.enable = true;

            # direnv
            programs.direnv = {
                enable = true;
                nix-direnv.enable = true;

                silent = true;
            };

            # nix-your-shell
            programs.nix-your-shell = {
                enable = true;
                nix-output-monitor.enable = true;
            };
        };
    };
}
