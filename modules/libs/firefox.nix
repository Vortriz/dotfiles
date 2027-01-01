{
    args = {
        lib' = {
            extension = slug: {
                install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
                installation_mode = "normal_installed";
            };

            extensionPrivate = slug: {
                install_url = "https://addons.mozilla.org/firefox/downloads/latest/${slug}/latest.xpi";
                installation_mode = "normal_installed";
                private_browsing = true;
            };
        };
    };
}
