{
    inputs,
    ...
}:
{
    unify = {
        nixos =
            {
                pkgs,
                ...
            }:
            {
                imports = [ inputs.stylix.nixosModules.stylix ];

                stylix = {
                    enable = true;
                    autoEnable = false;

                    polarity = "dark";

                    base16Scheme = {
                        scheme = "custom";
                        author = "vortriz";
                        variant = "dark";
                        base00 = "0d1117"; # Default bg
                        base01 = "161b22"; # Lighter bg (status bar, line number, folding mks)
                        base02 = "282e37"; # Selection bg
                        base03 = "899296"; # Comments, invisibles, line hl
                        base04 = "c6cdd5"; # Dark fg (status bars)
                        base05 = "ecf2f8"; # Default fg (caret, delimiters, Operators)
                        base06 = "dde5ed"; # Light fg (not often used)
                        base07 = "f2f7ff"; # Light bg (not often used)
                        base08 = "fdfffd"; # Variables, XML Tags, Markup Link Text, Markup Lists, Diff Deleted
                        base09 = "ffba7e"; # Integers, Boolean, Constants, XML Attributes, Markup Link Url
                        base0A = "fff091"; # Classes, Markup Bold, Search Text Background
                        base0B = "c5e1c3"; # Strings, Inherited Class, Markup Code, Diff Inserted
                        base0C = "8feddb"; # Support, regex, escape chars
                        base0D = "80c9ff"; # Function, methods, headings
                        base0E = "fac0ff"; # Keywords
                        base0F = "dfbdff"; # Deprecated, open/close embedded tags
                    };

                    opacity = {
                        applications = 0.8;
                        terminal = 0.8;
                    };

                    fonts = {
                        serif = {
                            package = pkgs.libertinus;
                            name = "Libertinus Serif";
                        };

                        sansSerif = {
                            package = pkgs.lato;
                            name = "Lato";
                        };

                        monospace = {
                            package = pkgs.maple-mono.Normal-NF-unhinted;
                            name = "Maple Mono Normal NF";
                        };

                        emoji = {
                            package = pkgs.noto-fonts-emoji;
                            name = "Noto Color Emoji";
                        };

                        sizes = {
                            applications = 12;
                            terminal = 12;
                        };
                    };
                };
            };

        home =
            {
                config,
                pkgs,
                ...
            }:
            {
                stylix = {
                    enable = true;
                    autoEnable = false;

                    targets = {
                        gtk.enable = true;
                        kde.enable = false; # doesnt work for qt6 for now
                    };
                };

                home = {
                    pointerCursor = {
                        enable = true;
                        package = pkgs.bibata-cursors;
                        name = "Bibata-Modern-Classic";
                        size = 24;
                    };

                    # xdg-ninja-ness
                    file = {
                        ".icons/default/index.theme".enable = false;
                        ".icons/${config.home.pointerCursor.name}".enable = false;
                    };
                };

                gtk = {
                    enable = true;
                    gtk2.enable = false;

                    iconTheme = {
                        package = pkgs.adwaita-icon-theme;
                        name = "Adwaita";
                    };
                };
            };
    };
}
