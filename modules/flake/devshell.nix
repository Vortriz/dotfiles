{
    inputs,
    ...
}:
{
    perSystem =
        {
            config,
            pkgs,
            system,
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
                    ++ (with inputs.vpkgs.legacyPackages.${system}.vpkgsUnstable; [
                        tack
                    ]);

                TACK_NIX_CONF_TOKENS = 1;
            };
        };
}
