{
    unify.home =
        {
            lib,
            pkgs,
            ...
        }:
        {
            home.packages = with pkgs; [
                haruna
                ffmpeg-full
            ];

            xdg.mimeApps = {
                defaultApplicationPackages = [ pkgs.haruna ];
                defaultApplications = lib.attrsets.genAttrs [
                    "video/matroska"
                ] (_: "org.kde.haruna.desktop");
            };
        };
}
