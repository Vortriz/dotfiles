{
    lib,
    pkgs,
    ...
}:
pkgs.writers.writeFishBin "close-all" {
    makeWrapperArgs = [
        "--prefix"
        "PATH"
        ":"
        "${lib.makeBinPath [
            pkgs.jaq
        ]}"
    ];
} (builtins.readFile ./close-all.fish)
