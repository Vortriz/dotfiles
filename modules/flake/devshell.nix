{ inputs, ... }: {
    perSystem =
        {
            config,
            pkgs,
            ...
        }:
        {
            devShells.default = pkgs.mkShell {
                inherit (config.pre-commit) shellHook;

                buildInputs = config.pre-commit.settings.enabledPackages;

                packages =
                    with pkgs;
                    [
                        # keep-sorted start
                        dix
                        fresh-editor
                        git
                        jaq
                        just
                        nh
                        nix-melt
                        ripgrep
                        # keep-sorted end
                    ]
                    ++ (map (i: inputs.${i}.packages.${pkgs.stdenv.hostPlatform.system}.default) [
                        "tack"
                        "npr"
                    ]);

                TACK_NIX_CONF_TOKENS = 1;
            };
        };
}
