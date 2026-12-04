{
    unify.home = { pkgs, ... }: {
        programs.bat = {
            enable = true;
            extraPackages = with pkgs.bat-extras; [
                batman
                batwatch
            ];
        };
        stylix.targets.bat.enable = true;
    };
}
