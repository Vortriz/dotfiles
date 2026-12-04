{
    unify.home =
        {
            pkgs,
            ...
        }:
        {
            home.packages = [ pkgs.pear-desktop ];

            wayland.windowManager.niri.settings._children = [
                {
                    window-rule = {
                        _children = [ { match._props.app-id = "com.github.th-ch.youtube-music"; } ];

                        default-column-width.proportion = 0.7;
                        default-window-height.proportion = 0.7;
                    };
                }
            ];
        };
}
