{
    unify.home =
        {
            config,
            lib,
            pkgs,
            ...
        }:
        {
            programs.zed-editor = rec {
                extensions = [
                    # keep-sorted start
                    "astro"
                    "deno"
                    "fish"
                    "harper"
                    "julia"
                    "just"
                    "latex"
                    "lua"
                    "nix"
                    "qml"
                    "quarto"
                    "scss"
                    "svelte"
                    "tombi"
                    "toml"
                    "typst"
                    "xml"
                    # keep-sorted end
                ];

                extraPackages = with pkgs; [
                    # keep-sorted start block=yes
                    bash-language-server
                    deno
                    harper
                    just-lsp
                    lemminx
                    lua-language-server
                    nil
                    nixd
                    package-version-server
                    ruff
                    rust-analyzer
                    tailwindcss-language-server
                    texlab
                    tinymist
                    tombi
                    ty
                    yaml-language-server
                    # keep-sorted end
                ];

                userSettings = {
                    auto_install_extensions = lib.attrsets.genAttrs extensions (_: false);

                    lsp = {
                        # keep-sorted start block=yes
                        astro-language-server.binary = {
                            # not sure why putting only in extraPackages does not work
                            path = lib.getExe pkgs.astro-language-server;
                            arguments = [ "--stdio" ];
                        };
                        json-language-server.binary = {
                            path = lib.getExe' pkgs.vscode-langservers-extracted "vscode-json-language-server";
                            arguments = [ "--stdio" ];
                        };
                        deno.binary.arguments = [ "lsp" ];
                        harper-ls.binary.arguments = [ "--stdio" ];
                        ruff.binary.arguments = [ "server" ];
                        tailwindcss-language-server.binary.arguments = [ "--stdio" ];
                        tombi.binary.arguments = [ "lsp" ];
                        ty.binary.arguments = [ "server" ];
                        jetls.binary = {
                            path = lib.getExe (
                                pkgs.writeShellScriptBin "jetls" ''
                                    exec distrobox enter acad -- sh -c 'exec "$HOME/.julia/bin/jetls" "$@"' _ "$@"
                                ''
                            );
                            arguments = [ "serve" ];
                        };
                        # xdg-ninja-ness
                        lemminx.settings.xml.server.workDir = "${config.xdg.cacheHome}/lemminx";
                        vscode-css-language-server.binary = {
                            path = lib.getExe' pkgs.vscode-langservers-extracted "vscode-css-language-server";
                            arguments = [ "--stdio" ];
                        };
                        vscode-html-language-server.binary = {
                            path = lib.getExe' pkgs.vscode-langservers-extracted "vscode-html-language-server";
                            arguments = [ "--stdio" ];
                        };
                        # keep-sorted end
                    };
                };
            };
        };
}
