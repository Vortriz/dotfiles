{
    lib,
    pkgs,
    ...
}:
pkgs.writers.writeFishBin "cycle-rr" {
    makeWrapperArgs = [
        "--prefix"
        "PATH"
        ":"
        "${lib.makeBinPath [
            pkgs.jaq
            pkgs.libnotify
        ]}"
    ];
} (builtins.readFile ./cycle-rr.fish)
