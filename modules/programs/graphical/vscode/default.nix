{
    unify.home =
        {
            config,
            pkgs,
            ...
        }:
        {
            programs.vscode = {
                enable = true;
                package = pkgs.vscode.override {
                    # xdg-ninja-ness
                    commandLineArgs = builtins.concatStringsSep " " [
                        # ''--extensions-dir "${config.xdg.dataHome}/vscode"''
                        ''--shared-data-dir "${config.xdg.stateHome}/vscode-shared"''
                    ];
                };

                # needs to be false for `"vscode/extensions".source` to be set
                mutableExtensionsDir = true;

                profiles.default = {
                    enableUpdateCheck = false;
                    enableExtensionUpdateCheck = false;

                    userSettings =
                        pkgs.substitute {
                            src = ./settings.json;
                            substitutions = [
                                "--subst-var-by"
                                "font-name"
                                config.stylix.fonts.monospace.name
                                "--subst-var-by"
                                "shell"
                                "fish"
                            ];
                        }
                        |> builtins.readFile
                        |> builtins.fromJSON;
                };
            };

            # vscode throws error of invalid argv.json file when using programs.vscode.argvSettings instead
            home.file.".vscode/argv.json".text = builtins.toJSON {
                enable-crash-reporter = false;
                password-store = "gnome-libsecret";
            };

            # --extensions-dir is not working, idk why
            # home.file.".vscode/extensions".enable = lib.mkForce false;
            # xdg.dataFile."vscode/extensions".source = config.home.file.".vscode/extensions".source;

            stylix.targets.vscode = {
                enable = true;
                profileNames = [ "default" ];
            };
        };
}
