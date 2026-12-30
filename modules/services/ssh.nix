{
    unify.nixos =
        {
            hostConfig,
            ...
        }:
        {
            services.openssh = {
                # Only outbound SSH is used; ssh client is installed by default.
                enable = false;

                settings = {
                    AllowUsers = [ hostConfig.username ];
                    # Opinionated: forbid root login through SSH.
                    PermitRootLogin = "no";
                    # Opinionated: use keys only.
                    # Remove if you want to SSH using passwords
                    PasswordAuthentication = false;
                };
            };
        };
}
