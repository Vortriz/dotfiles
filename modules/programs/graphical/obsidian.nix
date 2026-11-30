{
    unify = {
        nixos = {
            nixpkgs.overlays = [
                (_self: super: {
                    obsidian = super.obsidian.overrideAttrs (old: {
                        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ super.makeWrapper ];
                        postFixup = (old.postFixup or "") + ''
                            wrapProgram $out/bin/obsidian \
                              --add-flags "--password-store=gnome-libsecret"
                        '';
                    });
                })
            ];
        };

        home =
            {
                pkgs,
                ...
            }:
            {
                home.packages = [ pkgs.obsidian ];
            };
    };
}
