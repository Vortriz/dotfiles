{
    description = "Minimal scientific env";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
        systems.url = "github:nix-systems/x86_64-linux";
        devshell = {
            url = "github:numtide/devshell";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs =
        {
            nixpkgs,
            systems,
            devshell,
            ...
        }:
        let
            inherit (nixpkgs) lib;
            pkgsFor = lib.genAttrs (import systems) (
                system:
                import nixpkgs {
                    inherit system;
                    overlays = [ devshell.overlays.default ];
                }
            );
            forEachSystem = f: lib.genAttrs (import systems) (system: f pkgsFor.${system});
        in
        {
            formatter = forEachSystem (
                pkgs:
                pkgs.treefmt.withConfig {
                    runtimeInputs = [ pkgs.nixfmt ];
                    settings.formatter.nixfmt = {
                        command = "nixfmt";
                        includes = [ "*.nix" ];
                        options = [ "--indent=4" ];
                    };
                }
            );

            # Impurely using uv to manage virtual environments
            devShells = forEachSystem (
                pkgs:
                let
                    python-pkg = pkgs.python3;
                in
                {
                    default = pkgs.devshell.mkShell {
                        name = "python";
                        devshell.motd = "";

                        packages = [
                            python-pkg
                        ]
                        ++ (with pkgs; [
                            uv
                            nodejs_latest
                            ruff
                        ]);

                        env = [
                            {
                                # Prevent uv from managing Python downloads
                                name = "UV_PYTHON_DOWNLOADS";
                                value = "never";
                            }
                            {
                                # Force uv to use nixpkgs Python interpreter
                                name = "UV_PYTHON";
                                value = python-pkg.interpreter;
                            }
                            {
                                # Python libraries often load native shared objects using dlopen(3).
                                # Setting LD_LIBRARY_PATH makes the dynamic library loader aware of libraries without using RPATH for lookup.
                                # We use manylinux2014 which is compatible with 3.7.8+, 3.8.4+, 3.9.0+
                                name = "LD_LIBRARY_PATH";
                                prefix = lib.makeLibraryPath pkgs.pythonManylinuxPackages.manylinux2014;
                            }
                        ];

                        devshell.startup.default.text = "unset PYTHONPATH";
                    };
                }
            );
        };
}
