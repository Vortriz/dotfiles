{
    unify.home =
        {
            pkgs,
            ...
        }:
        {
            home.packages = with pkgs; [
                # keep-sorted start
                android-tools
                antigravity-cli
                just
                libnotify
                magic-wormhole
                ookla-speedtest
                ouch
                pandoc
                rclone
                s-tui
                trash-cli
                wl-clipboard
                # keep-sorted end
            ];
        };
}
