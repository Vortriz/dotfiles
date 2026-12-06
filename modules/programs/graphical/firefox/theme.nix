{
    inputs,
    ...
}:
{
    unify.home =
        {
            pkgs,
            ...
        }:
        let
            inherit (inputs) shyfox;
        in
        {
            xdg.configFile."mozilla/firefox/default/chrome" = {
                source = "${shyfox}/chrome";
                recursive = true;
            };
            programs.firefox.profiles.default = {
                settings = {
                    "toolkit.legacyUserProfileCustomizations.stylesheets" = true; # Allow userChrome.css
                    "shyfox.disable.floating.search" = true;
                    "sidebar.revamp" = false;
                };
                extraConfig = builtins.readFile "${shyfox}/user.js";
            };

            home.packages = [ pkgs.fxcss ];
        };
}
