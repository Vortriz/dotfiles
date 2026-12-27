{
    unify.home =
        {
            lib,
            pkgs,
            ...
        }:
        {
            programs.mcp = {
                enable = false;

                servers = {
                    nixos.command = lib.getExe pkgs.mcp-nixos;
                };
            };
        };
}
