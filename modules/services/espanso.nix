{
    inputs,
    ...
}:
{
    unify = {
        nixos =
            {
                config,
                lib,
                pkgs,
                ...
            }:
            {
                security.wrappers.espanso = {
                    capabilities = "cap_dac_override+p";
                    owner = "root";
                    group = "root";
                    source = lib.getExe (
                        pkgs.espanso-wayland.override { securityWrapperPath = config.security.wrapperDir; }
                    );
                };
            };

        home =
            {
                lib,
                pkgs,
                osConfig,
                ...
            }:
            {
                services.espanso = {
                    enable = true;
                    configs.default = {
                        show_notifications = false;
                        search_shortcut = "ALT+SHIFT+SPACE";
                    };
                    matches.default.matches = [
                        {
                            trigger = ":n-";
                            replace = "–";
                        }
                        {
                            trigger = ":m-";
                            replace = "—";
                        }
                    ];
                };

                # plugins
                xdg.configFile = lib.attrsets.listToAttrs (
                    map
                        (name: {
                            name = "espanso/match/packages/${name}";
                            value.source =
                                inputs.vpkgs.legacyPackages.${pkgs.stdenv.hostPlatform.system}.espansoPackages.${name};
                        })
                        [
                            "greek-letters-improved"
                            "math-symbols"
                            "super-sub-scripts"
                            "actually-all-emojis-spaces"
                            "lower-upper"
                        ]
                );

                systemd.user.services.espanso.Service.ExecStart =
                    lib.mkForce "${osConfig.security.wrapperDir}/espanso daemon";

                wayland.windowManager.niri.settings._children = [
                    {
                        window-rule = {
                            _children = [ { match._props.app-id = "Espanso.SyncTool"; } ];

                            open-floating = true;
                            opacity = 0.0;
                        };
                    }
                ];
            };
    };
}
