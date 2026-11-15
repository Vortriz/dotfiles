{
    unify.home =
        {
            lib,
            pkgs,
            ...
        }:
        let
            ns = pkgs.writeShellApplication {
                name = "ns";
                runtimeInputs = with pkgs; [
                    fzf
                    nix-search-tv
                ];
                text = builtins.readFile ../../../scripts/nix-search-tv/script.sh;
            };
        in
        {
            home.packages = [
                pkgs.nix-search-tv
                ns
            ];

            xdg.configFile."nix-search-tv/config.json".text = lib.toJSON {
                indexes = [
                    "nixpkgs"
                    "nixos"
                    "home-manager"
                    "nur"
                    "noogle"
                ];
            };

            wayland.windowManager.niri.settings.binds."Mod+P" = {
                spawn-sh = "xdg-terminal-exec --app-id=nix-search-tv ${lib.getExe ns}";
                _props.hotkey-overlay-title = "Open nix-search-tv";
            };
        };
}
