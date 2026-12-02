{
    unify = {
        nixos = {
            services = {
                asusd.enable = true;

                printing.enable = true;

                speechd.enable = false;
            };
        };

        home = {
            services.wl-clip-persist.enable = true;
        };
    };
}
