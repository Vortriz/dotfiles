{
    unify = {
        nixos =
            {
                lib,
                ...
            }:
            {
                environment = {
                    pathsToLink = [
                        "/share/xdg-desktop-portal"
                        "/share/applications"
                    ];

                    # xdg-ninja-ness
                    sessionVariables.XCURSOR_PATH = lib.mkForce [
                        "$HOME/.local/share/icons"
                    ];
                };
            };

        home =
            {
                lib,
                config,
                hostConfig,
                ...
            }:
            let
                inherit (hostConfig.dirs) downloads storage;
                inherit (config.xdg)
                    dataHome
                    configHome
                    cacheHome
                    stateHome
                    ;
            in
            {
                xdg = {
                    enable = true;
                    # For setting default applications
                    mimeApps.enable = true;

                    userDirs = {
                        enable = true;
                        setSessionVariables = true;

                        download = downloads;
                        projects = "${storage}/dev";
                    }
                    // (lib.attrsets.genAttrs [ "pictures" "videos" "music" "documents" ] (type: "${storage}/${type}"));
                };

                home = {
                    preferXdgDirectories = true;

                    sessionVariables = {
                        UV_CACHE_DIR = "${hostConfig.dirs.storage}/dev/.cache/uv";

                        # xdg-ninja-ness
                        # keep-sorted start
                        ANDROID_HOME = "${dataHome}/android";
                        CARGO_HOME = "${dataHome}/cargo";
                        COPILOT_HOME = "${configHome}/copilot";
                        DOTNET_CLI_HOME = "${dataHome}/dotnet";
                        GNUPGHOME = "${dataHome}/gnupg";
                        HISTFILE = "${stateHome}/bash/history";
                        IPYTHONDIR = "${configHome}/ipython";
                        JUPYTER_CONFIG_DIR = "${configHome}/jupyter";
                        NODE_REPL_HISTORY = "${stateHome}/node_repl_history";
                        NPM_CONFIG_CACHE = "${cacheHome}/npm";
                        NPM_CONFIG_INIT_MODULE = "${configHome}/npm/config/npm-init.js";
                        NPM_CONFIG_TMP = "$XDG_RUNTIME_DIR/npm";
                        NPM_CONFIG_USERCONFIG = "${configHome}/npm/config";
                        PYTHON_HISTORY = "${stateHome}/python_history";
                        RUSTUP_HOME = "${dataHome}/rustup";
                        # keep-sorted end
                    };
                };
            };
    };
}
