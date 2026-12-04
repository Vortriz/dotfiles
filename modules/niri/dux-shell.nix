{
    unify = {
        nixos = {
            programs.dux-shell.enable = true;
        };

        home =
            {
                config,
                lib,
                pkgs,
                ...
            }:
            {
                wayland.windowManager.niri.settings =
                    let
                        bindsAllowWhenLocked = lib.mapAttrs (
                            _: cmd: {
                                spawn-sh = "dms ipc ${cmd}";
                                _props.allow-when-locked = true;
                            }
                        );

                        inherit (config.lib.stylix.colors.withHashtag) base0E;
                    in
                    {
                        _children = [
                            {
                                include = {
                                    _props.optional = true;
                                    _args = [ "dms/wpblur.kdl" ];
                                };
                            }
                            {
                                include = {
                                    _props.optional = true;
                                    _args = [ "dms/layout.kdl" ];
                                };
                            }

                            {
                                window-rule = {
                                    _children = [ { match._props.title = "System Monitor"; } ];

                                    default-window-height.proportion = 0.6;
                                    default-column-width.proportion = 0.6;

                                    focus-ring.active-color = base0E;
                                    border.active-color = base0E;
                                };
                            }
                        ];

                        binds = {
                            "Mod+B" = {
                                spawn-sh = "dms ipc bar toggle index 0";
                                _props.hotkey-overlay-title = "Toggle Bar";
                            };
                            "Mod+N" = {
                                spawn-sh = "dms ipc notifications toggle";
                                _props.hotkey-overlay-title = "Toggle Notification Center";
                            };
                            "Mod+I" = {
                                spawn-sh = "dms ipc settings toggle";
                                _props.hotkey-overlay-title = "Toggle Settings";
                            };
                            "Mod+X" = {
                                spawn-sh = "dms ipc powermenu toggle";
                                _props.hotkey-overlay-title = "Toggle Power Menu";
                            };

                            "Mod+C" = {
                                spawn-sh = lib.getExe (
                                    pkgs.writers.writeFishBin "pick-color"
                                        {
                                            makeWrapperArgs = [
                                                "--prefix"
                                                "PATH"
                                                ":"
                                                "${lib.makeBinPath [
                                                    pkgs.jaq
                                                    pkgs.piccolo
                                                    pkgs.wl-clipboard
                                                ]}"
                                            ];
                                        }
                                        ''
                                            set -l color $(dms color pick --json | jaq -r .hex)
                                            wl-copy $color
                                            piccolo --hex $color
                                        ''
                                );
                                _props.hotkey-overlay-title = "Open color picker";
                            };

                            "Ctrl+Shift+Escape" = {
                                spawn-sh = "dms ipc processlist toggle";
                                _props.hotkey-overlay-title = "Toggle Process List";
                            };
                        }
                        // (bindsAllowWhenLocked {
                            "XF86AudioPause" = "mpris playPause";
                            "XF86AudioRaiseVolume" = "audio increment 3";
                            "XF86AudioLowerVolume" = "audio decrement 3";
                            "XF86AudioMute" = "audio mute";
                            "XF86AudioMicMute" = "audio micmute";
                            "XF86MonBrightnessUp" = "brightness increment 5 \"\"";
                            "XF86MonBrightnessDown" = "brightness decrement 5 \"\"";
                        });
                    };

                home.packages = with pkgs; [
                    wl-mirror
                ];
            };
    };
}
