{ inputs, ... }: {
    unify = {
        home =
            {
                lib,
                pkgs,
                ...
            }:
            {
                imports = [
                    inputs.dux-shell.homeModules.default
                ];

                programs.dank-material-shell = {
                    enable = true;
                    systemd.enable = true;
                };

                wayland.windowManager.niri.settings =
                    let
                        bindsAllowWhenLocked = lib.mapAttrs (
                            _: cmd: {
                                spawn-sh = "dms ipc ${cmd}";
                                _props.allow-when-locked = true;
                            }
                        );
                    in
                    {
                        include = [
                            { _args = [ "dms/wpblur.kdl" ]; }
                            { _args = [ "dms/layout.kdl" ]; }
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
                                                    pkgs.zenity
                                                    pkgs.wl-clipboard
                                                ]}"
                                            ];
                                        }
                                        ''
                                            set -l color $(dms color pick --json | jaq -r .hex)
                                            wl-copy $color
                                            zenity --color-selection --title 'Color picker' --color $color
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
