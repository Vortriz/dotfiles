{
    unify = {
        nixos =
            {
                pkgs,
                ...
            }:
            {
                # this is required for nixos config
                # only using home-manager options won't do
                programs.niri = {
                    enable = true;
                    package = pkgs.vpkgsUnstable.niri;
                    useNautilus = false;
                };
            };

        home =
            {
                pkgs,
                ...
            }:
            {
                wayland.windowManager.niri = {
                    enable = true;
                    package = pkgs.vpkgsUnstable.niri;
                    portalPackage = null;
                    xwaylandSatellitePackage = pkgs.vpkgsUnstable.xwayland-satellite;
                };

                xdg.portal = {
                    enable = true;

                    # this is pretty much the same as what `configPackages` niri module
                    # does # but we have to manually define this because we also need to
                    # configure termfilechooser
                    config.niri = {
                        default = [
                            "gnome"
                            "gtk"
                        ];
                        "org.freedesktop.impl.portal.Access" = "gtk";
                        "org.freedesktop.impl.portal.ScreenCast" = "gnome";
                        "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
                    };

                    extraPortals = with pkgs; [
                        xdg-desktop-portal-gnome
                        xdg-desktop-portal-gtk
                    ];
                };
            };
    };
}
