{
    inputs,
    ...
}:
{
    unify.home =
        {
            config,
            pkgs,
            ...
        }:
        {
            # uses legacy paths (`.antigravity` and `$XDG_CONFIG_HOME/Antigravity`)
            disabledModules = [ "programs/antigravity.nix" ];

            imports = [
                (import (inputs.home-manager + "/modules/programs/vscode/mkVscodeModule.nix") {
                    modulePath = [
                        "programs"
                        "antigravity-ide"
                    ];
                    name = "Antigravity IDE";
                    packageName = "antigravity-ide";
                    nameShort = "Antigravity IDE";
                    dataFolderName = ".antigravity-ide";
                    skipVersionCheck = true;
                })
            ];

            programs.antigravity-ide = {
                enable = true;
                package = pkgs.antigravity-ide-fhs; # [TODO] use non-fhs version after #589441

                mutableExtensionsDir = config.programs.vscode.mutableExtensionsDir;
                profiles = config.programs.vscode.profiles;
            };

            home.file.".antigravity-ide/argv.json".text = config.home.file.".vscode/argv.json".text;

            home.packages = [ pkgs.antigravity-cli ];
        };
}
