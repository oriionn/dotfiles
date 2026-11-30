{ pkgs, config, ... }:

{
    # Docker
    virtualisation.docker = {
        enable = false;
        rootless = {
            enable = true;
            setSocketVariable = true;
        };
    };

    # Podman
    virtualisation.podman.enable = true;

    # Virtual Machines
    virtualisation.libvirtd = {
        enable = true;
        onBoot = "start";
        onShutdown = "shutdown";
        allowedBridges = [ "virbr0" ];
    };
    programs.virt-manager.enable = true;
    networking.firewall.trustedInterfaces = [ "virbr0" ];

    # Waydroid
    virtualisation.waydroid = {
        enable = true;
        package = if config.networking.nftables.enable
            then pkgs.waydroid-nftables
            else pkgs.waydroid;
    };
    environment.systemPackages = [ pkgs.wl-clipboard ];
}
