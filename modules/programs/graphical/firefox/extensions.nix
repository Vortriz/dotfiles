{
    unify.home =
        {
            lib',
            ...
        }:
        let
            inherit (lib') extension extensionPriv;
        in
        {
            programs.firefox.policies.ExtensionSettings = builtins.listToAttrs [
                # find in source page by `byGUID`
                # keep-sorted start
                (extension "bitwarden-password-manager" "{446900e4-71c2-419f-a6a7-df9c091e268b}")
                (extension "darkreader" "addon@darkreader.org")
                (extension "istilldontcareaboutcookies" "idcac-pub@guus.ninja")
                (extension "markdown-here" "markdown-here-webext@adam.pritchard")
                (extension "raindropio" "jid0-adyhmvsP91nUO8pRv0Mn2VKeB84@jetpack")
                (extension "refined-github-" "{a4c4eda4-fb84-4a84-b4a1-f7c1cbf2a1ad}")
                (extension "sci-hub-addon" "{6031c27b-5ae2-4449-a7fd-ac7feabb4ef3}")
                (extension "sponsorblock" "sponsorBlocker@ajay.app")
                (extension "tabliss" "extension@tabliss.io")
                (extension "tampermonkey" "firefox@tampermonkey.net")
                (extensionPriv "sidebery" "{3c078156-979c-498b-8990-85f7987dd929}")
                (extensionPriv "ublock-origin" "uBlock0@raymondhill.net")
                (extensionPriv "userchrome-toggle-extended" "userchrome-toggle-extended@n2ezr.ru")
                # keep-sorted end
            ];
        };
}
