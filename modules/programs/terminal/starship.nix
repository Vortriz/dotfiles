{
    unify.home =
        {
            pkgs,
            ...
        }:
        {
            programs.starship = {
                enable = true;

                settings = fromTOML (
                    builtins.readFile "${pkgs.starship}/share/starship/presets/nerd-font-symbols.toml"
                );
            };
        };
}
