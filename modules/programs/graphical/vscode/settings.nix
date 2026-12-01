{
    unify = {
        home =
            {
                config,
                ...
            }:
            {
                programs.vscode.profiles.default.userSettings = {
                    "[nix]" = {
                        "editor.detectIndentation" = false;
                        "editor.tabSize" = 4;
                    };
                    "[typst]" = {
                        "editor.wordSeparators" = "`~!@#$%^&*()=+[{]}\\|;:'\",.<>/?";
                        "editor.tabSize" = 4;
                    };
                    "diffEditor.ignoreTrimWhitespace" = false;
                    "direnv.restart.automatic" = true;
                    "editor.detectIndentation" = false;
                    "editor.fontLigatures" = "'calt'";
                    "editor.indentSize" = "tabSize";
                    "editor.insertSpaces" = true;
                    "editor.semanticTokenColorCustomizations" = {
                        rules = {
                            "*.static" = {
                                italic = true;
                            };
                            interface = {
                                italic = true;
                            };
                            keyword = {
                                italic = true;
                            };
                            selfParameter = {
                                italic = true;
                            };
                        };
                    };
                    "editor.tabSize" = 4;
                    "editor.tokenColorCustomizations" = {
                        textMateRules = [
                            {
                                scope = [
                                    "constant.language.undefined"
                                    "constant.language.null"
                                    "constant.language.nullptr"
                                    "meta.type keyword.operator.expression.typeof"
                                    "meta.type keyword.operator.expression.keyof"
                                    "keyword.control"
                                    "keyword.function"
                                    "keyword.operator.new"
                                    "keyword.operator.borrow.and.rust"
                                    "storage.type"
                                    "storage.modifier"
                                    "variable.language.this"
                                    "markup.italic"
                                ];
                                settings = {
                                    fontStyle = "italic";
                                };
                            }
                        ];
                    };
                    "explorer.confirmDragAndDrop" = false;
                    "extensions.autoUpdate" = "off";
                    "files.trimTrailingWhitespace" = true;
                    "git.confirmSync" = false;
                    "github.copilot.enable" = {
                        "*" = true;
                        markdown = true;
                    };
                    "nix.enableLanguageServer" = true;
                    "nix.serverPath" = "nixd";
                    "terminal.integrated.defaultProfile.linux" = "fish";
                    "terminal.integrated.fontFamily" = "'${config.stylix.fonts.monospace.name}'";
                    "tinymist.formatterIndentSize" = 4;
                    "window.zoomLevel" = 1.2;
                    "workbench.colorTheme" = "Stylix";
                    "workbench.tree.indent" = 12;
                };
            };
    };
}
