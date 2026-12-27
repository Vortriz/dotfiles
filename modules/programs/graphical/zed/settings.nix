{
    unify.home =
        {
            lib,
            config,
            pkgs,
            ...
        }:
        let
            fontName = lib.mkForce config.stylix.fonts.monospace.name;
            fontSize = lib.mkForce 18;
        in
        {
            programs.zed-editor = {
                enableMcpIntegration = true;
                mutableUserSettings = false;

                userSettings = {
                    # keep-sorted start block=yes
                    agent = {
                        default_model = {
                            provider = "copilot";
                            model = "gpt-4.1"; # [TODO] update this when zed allows the user to choose the goddamn copilot binary
                        };
                        dock = "right";
                        threads_sidebar.position = "right";
                    };
                    agent_servers = {
                        antigravity-acp = {
                            type = "custom";
                            command = lib.getExe pkgs.antigravity-cli;
                            args = [ "acp" ];
                        };
                    };
                    auto_update = false;
                    buffer_font_family = fontName;
                    buffer_font_size = fontSize;
                    cursor_shape = "bar";
                    edit_predictions = {
                        provider = "copilot";
                        allow_data_collection = "no";
                    };
                    experimental.permissions = {
                        default = "prompt";
                        management = "ask";
                        resources = [
                            {
                                resource = {
                                    kind = "npm";
                                    payload = {
                                        name = "node";
                                    };
                                };
                                management = null;
                                commands = [
                                    {
                                        permission = "denied";
                                        command = "install";
                                    }
                                    {
                                        permission = "denied";
                                        command = "latest_version";
                                    }
                                ];
                            }
                        ];
                    };
                    git.inline_blame.enabled = false;
                    git_panel.dock = "left";
                    icon_theme = "Modern Icons (Dark)";
                    languages = {
                        Nix = {
                            format_on_save = "on";
                            language_servers = [
                                "nixd"
                                "nil"
                            ];
                            formatter.external = {
                                command = "nix";
                                arguments = [
                                    "fmt"
                                    "--"
                                    "--stdin"
                                    "{buffer_path}"
                                ];
                            };
                        };
                        Python = {
                            format_on_save = "off";
                            language_servers = [
                                "ruff"
                                "ty"
                                "!basedpyright"
                            ];
                        };
                        JavaScript = {
                            language_servers = [
                                "deno"
                                "!typescript-language-server"
                                "!vtsls"
                                "!eslint"
                            ];
                            formatter = "language_server";
                        };
                        TypeScript = {
                            language_servers = [
                                "deno"
                                "!typescript-language-server"
                                "!vtsls"
                                "!eslint"
                            ];
                            formatter = "language_server";
                        };
                        TSX = {
                            language_servers = [
                                "deno"
                                "!typescript-language-server"
                                "!vtsls"
                                "!eslint"
                            ];
                            formatter = "language_server";
                        };
                        TOML = {
                            formatter = "language_server";
                            language_servers = [ "tombi" ];
                        };
                    };
                    load_direnv = "direct";
                    minimap = {
                        show = "always";
                        thumb = "always";
                    };
                    node = {
                        path = lib.getExe pkgs.nodejs_latest;
                        npm_path = lib.getExe' pkgs.nodejs_latest "npm";
                    };
                    tab_size = 4;
                    tabs = {
                        file_icons = true;
                        git_status = true;
                    };
                    terminal = {
                        detect_venv.on.activate_script = "fish";
                        cursor_shape = "bar";
                        toolbar.breadcrumbs = false;
                        line_height = "comfortable";
                    };
                    ui_font_family = fontName;
                    ui_font_size = fontSize;
                    unnecessary_code_fade = 0.5;
                    use_smartcase_search = true;
                    theme = "Custom Dark";
                    project_panel.dock = "left";
                    outline_panel.dock = "left";
                    # keep-sorted end
                };
            };
        };
}
