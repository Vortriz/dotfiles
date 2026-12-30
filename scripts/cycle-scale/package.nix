{
    lib,
    pkgs,
    ...
}:
pkgs.writers.writeFishBin "cycle-scale" {
    makeWrapperArgs = [
        "--prefix"
        "PATH"
        ":"
        "${lib.makeBinPath [
            pkgs.jaq
            pkgs.libnotify
        ]}"
    ];
} (builtins.readFile ./cycle-scale.fish)
