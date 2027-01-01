{
    unify.home =
        {
            lib',
            ...
        }:
        let
            inherit (lib') extension extensionPrivate;
        in
        {
            programs.firefox.policies.ExtensionSettings = {
                # find in source page by `byGUID`
                # keep-sorted start
                "addon@darkreader.org" = extension "darkreader";
                "extension@tabliss.io" = extension "tabliss";
                "firefox@tampermonkey.net" = extension "tampermonkey";
                "idcac-pub@guus.ninja" = extension "istilldontcareaboutcookies";
                "jid0-adyhmvsP91nUO8pRv0Mn2VKeB84@jetpack" = extension "raindropio";
                "markdown-here-webext@adam.pritchard" = extension "markdown-here";
                "sponsorBlocker@ajay.app" = extension "sponsorblock";
                "uBlock0@raymondhill.net" = extensionPrivate "ublock-origin";
                "userchrome-toggle-extended@n2ezr.ru" = extensionPrivate "userchrome-toggle-extended";
                "{3c078156-979c-498b-8990-85f7987dd929}" = extensionPrivate "sidebery";
                "{446900e4-71c2-419f-a6a7-df9c091e268b}" = extension "bitwarden-password-manager";
                "{6031c27b-5ae2-4449-a7fd-ac7feabb4ef3}" = extension "sci-hub-addon";
                "{a4c4eda4-fb84-4a84-b4a1-f7c1cbf2a1ad}" = extension "refined-github-";
                # keep-sorted end
            };
        };
}
