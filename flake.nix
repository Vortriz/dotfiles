{
    description = "Vortriz's NixOS configuration";

    outputs =
        { self, ... }@args:
        let
            inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
            self' = self // {
                inherit inputs;
            };

            inherit (inputs.nixpkgs.lib.fileset) toList fileFilter;
            inherit (inputs.nixpkgs.lib.strings) hasPrefix;

            import-tree =
                path: fileFilter (file: file.hasExt "nix" && !(hasPrefix "_" file.name)) path |> toList;
            import-multiple-trees = paths: (map import-tree paths) |> builtins.concatLists;
        in
        inputs.flake-parts.lib.mkFlake
            {
                inherit inputs;
                self = self';
            }
            {
                systems = import inputs.systems;

                imports = [
                    inputs.unify.flakeModule
                ]
                ++ (import-multiple-trees [
                    ./hosts
                    ./modules
                ]);

                flake.templates = import ./templates;
            };

    nixConfig = {
        extra-substituters = [
            "https://vortriz.cachix.org?priority=41"
        ];
        extra-trusted-public-keys = [
            "vortriz.cachix.org-1:j+5MefZe7ymiJVrFW7kgX0maoW/QwxN3EQnDrmd1v2I="
        ];
    };
}
