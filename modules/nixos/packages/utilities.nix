{ pkgs, ... }:

{
    environment.systemPackages = with pkgs; [
        udiskie
        swaynotificationcenter
        nwg-bar
        kdePackages.dolphin
        brightnessctl
        xdg-utils
        networkmanagerapplet
        glib
        unzip
        dnsmasq # Libvirtd network
        ffmpeg-full
        imagemagick
        nmap
        socat
        psmisc
        gh
        bubblewrap
        hyperfine
        typst
        pandoc
        wtype
    ];
}
