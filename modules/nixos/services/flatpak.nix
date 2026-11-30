{ lib, ... }:

{
    services.flatpak = {
        enable = true;
        packages = [
            {
                appId = "com.hypixel.HytaleLauncher";
                bundle = "file://${../../../flatpaks/hytale/app.flatpak}";
                sha256 = lib.fileContents ../../../flatpaks/hytale/sha256.txt;
            }
            "org.vinegarhq.Sober"
            {
                flatpakref = "https://release.silverbullet.md/flatpak/silverbullet.flatpakref";
                sha256 = lib.fileContents ../../../flatpaks/silverbullet.sha256.txt;
            }
        ];
        uninstallUnmanaged = true;
    };
}
