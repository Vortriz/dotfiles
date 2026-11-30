{
    unify.nixos =
        {
            pkgs,
            ...
        }:
        {
            services = {
                # Auto mounting
                udisks2.enable = true;
                devmon.enable = true;
            };

            programs.gnome-disks.enable = true;

            environment.systemPackages = with pkgs; [
                exfatprogs
                baobab
                kdePackages.partitionmanager
            ];
        };
}
