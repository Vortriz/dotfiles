{
    unify.home = {
        programs.vesktop = {
            enable = true;

            settings = ./settings.json |> builtins.readFile |> builtins.fromJSON;

            vencord = {
                useSystem = true;
                settings = {
                    autoUpdate = false;
                    autoUpdateNotification = false;
                };
            };
        };
    };
}
