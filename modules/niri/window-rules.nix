{
    unify.home =
        {
            config,
            ...
        }:
        {
            wayland.windowManager.niri.settings._children = [
                # general rules
                {
                    window-rule = {
                        clip-to-geometry = true;
                        geometry-corner-radius = 12.0;
                        draw-border-with-background = false;
                    };
                }
                {
                    window-rule = {
                        match._props.is-window-cast-target = true;

                        focus-ring.off = [ ];
                        border = {
                            on = [ ];
                            width = 2;
                            active-color = "#85e89d";
                        };
                        shadow = {
                            on = [ ];
                            color = "#85e89d70";
                        };
                    };
                }

                # bulk window rules
                {
                    window-rule = {
                        open-maximized = true;

                        _children = [
                            { match._props.app-id = "firefox"; }
                            { match._props.app-id = "yazi"; }
                            { match._props.app-id = "org.kde.haruna"; }
                            { match._props.app-id = "code"; }
                            { match._props.app-id = "md.obsidian.Obsidian"; }
                            { match._props.app-id = "sioyek"; }
                            { match._props.app-id = "Zotero"; }
                            { match._props.app-id = "dev.zed.Zed"; }
                            { match._props.app-id = "vesktop"; }
                            { match._props.app-id = "nix-search-tv"; }
                            { match._props.app-id = "^libreoffice-.*$"; }
                            { match._props.title = "^LibreOffice"; }
                            { match._props.app-id = "ONLYOFFICE"; }
                            { match._props.app-id = "antigravity-ide"; }
                        ];
                    };
                }
                {
                    window-rule = {
                        open-floating = true;
                        border = {
                            on = [ ];
                            width = 2;
                            inactive-color = config.lib.stylix.colors.withHashtag.base03;
                        };
                        shadow.on = [ ];

                        _children = [
                            { match._props.app-id = "org.gnome.Calculator"; }
                            { match._props.title = "System Monitor"; }
                            { match._props.app-id = "art.fatdawlf.Piccolo"; }
                        ];
                    };
                }
                {
                    window-rule = {
                        default-column-display = "tabbed";

                        _children = [
                            { match._props.app-id = "kitty"; }
                            { match._props.app-id = "sioyek"; }
                        ];
                    };
                }
                {
                    window-rule = {
                        scroll-factor = 0.4;

                        _children = [
                            { match._props.app-id = "md.obsidian.Obsidian"; }
                            { match._props.app-id = "com.github.th-ch.youtube-music"; }
                            { match._props.app-id = "vesktop"; }
                        ];
                    };
                }
                {
                    window-rule = {
                        background-effect = {
                            blur = true;
                            xray = false;
                        };

                        _children = [
                            { match._props.app-id = "firefox"; }
                            { match._props.app-id = "kitty"; }
                            { match._props.app-id = "yazi"; }
                            { match._props.app-id = "nix-search-tv"; }
                            { match._props.title = "Vicinae Settings"; }
                            { match._props.app-id = "dev.zed.Zed"; }
                        ];
                    };
                }

                # workspace rules
                {
                    window-rule = {
                        open-on-workspace = "Acad";
                        open-focused = true;

                        _children = [
                            { match._props.app-id = "md.obsidian.Obsidian"; }
                            { match._props.app-id = "sioyek"; }
                            { match._props.app-id = "Zotero"; }
                        ];
                    };
                }
                {
                    window-rule = {
                        open-on-workspace = "Browse";
                        open-focused = true;

                        _children = [
                            { match._props.app-id = "firefox"; }
                            { match._props.app-id = "com.github.th-ch.youtube-music"; }
                            { match._props.app-id = "vesktop"; }
                            { match._props.app-id = "org.telegram.desktop"; }
                        ];
                    };
                }
                {
                    window-rule = {
                        open-on-workspace = "Code";
                        open-focused = true;

                        _children = [
                            { match._props.app-id = "dev.zed.Zed"; }
                            { match._props.app-id = "code"; }
                        ];
                    };
                }
            ];
        };
}
