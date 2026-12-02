{
    unify.home =
        {
            hostConfig,
            config,
            ...
        }:
        {
            programs.vicinae.settings = {
                "$schema" = "https://vicinae.com/schemas/config.json";
                pop_to_root_on_close = true;
                font.normal.family = config.stylix.fonts.monospace.name;
                launcher_window.opacity = 0.75;
                providers = {
                    ai.enabled = false;
                    applications.entrypoints = {
                        "calc".alias = "sheets";
                        "com.github.th-ch.youtube-music".alias = "music";
                        "vesktop".alias = "discord";
                    };
                    browser-extension.enabled = false;
                    calculator.entrypoints.refresh-rates.enabled = true;
                    core.entrypoints = {
                        documentation.enabled = false;
                        oauth-token-store.enabled = false;
                        open-config-file.enabled = false;
                        open-default-config.enabled = false;
                        report-bug.enabled = false;
                        sponsor.enabled = false;
                    };
                    developer.enabled = false;
                    files = {
                        preferences = {
                            autoIndexing = true;
                            indexingPaths = [
                                "${hostConfig.dirs.storage}/nonlinear-vault"
                                config.xdg.userDirs.download
                            ];
                        };
                        entrypoints.search.alias = "sf";
                    };
                    media.enabled = false;
                    power.entrypoints = {
                        hibernate.enabled = false;
                        lock.enabled = false;
                        soft-reboot.enabled = false;
                        suspend.enabled = false;
                        logout.preferences.confirm = false;
                        power-off.preferences.confirm = false;
                        reboot.preferences.confirm = false;
                        sleep.preferences.confirm = false;
                    };
                    wm.enabled = false;
                };
            };
        };
}
