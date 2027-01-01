{
    unify.home = {
        programs.firefox.policies = {
            # keep-sorted start
            AutofillAddressEnabled = false;
            AutofillCreditCardEnabled = false;
            DisableFirefoxStudies = true;
            DisablePocket = true;
            DisableTelemetry = true;
            DisplayBookmarksToolbar = "never";
            DisplayMenuBar = "default-off";
            EnableTrackingProtection = {
                Value = true;
                Locked = true;
                Cryptomining = true;
                Fingerprinting = true;
            };
            # keep-sorted end
        };
    };
}
