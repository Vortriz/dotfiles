{
    inputs,
    ...
}:
{
    unify.nixos =
        {
            config,
            lib,
            pkgs,
            ...
        }:
        {
            boot = {
                plymouth = {
                    enable = false;
                    theme = "nixos-loading-spin";
                    themePackages = [
                        inputs.nixos-plymouth.packages.${pkgs.stdenv.hostPlatform.system}.nixos-loading-spin
                    ];
                };

                # max resolution so that loader graphics look good
                # (RIP boot entry chooser)
                loader.systemd-boot.consoleMode = "max";

                # Enable "Silent boot"
                consoleLogLevel = 3;

                # Kernel parameters for clean boot
                kernelParams = [
                    "quiet"
                    "rd.udev.log_level=3"
                    "rd.systemd.show_status=auto"
                ]
                ++ lib.optional config.boot.plymouth.enable "splash";

                loader.timeout = 0;
            };
        };
}
