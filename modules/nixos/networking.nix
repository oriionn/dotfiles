{ pkgs, ... }:

{
    # Firewall
    networking.nftables.enable = true;
    networking.firewall.backend = "nftables";
    networking.firewall.allowedTCPPorts = [
        3131 # Deskreen
    ];

    # Network Manager
    networking.networkmanager = {
        enable = true;
        dns = "systemd-resolved";

        plugins = with pkgs; [
            networkmanager-openconnect
        ];
    };

    services.resolved = {
        enable = true;

        settings.Resolve = {
            DNS = [
                "194.242.2.2 #dns.mullvad.net"
                "1.1.1.1 #cloudflare-dns.com"
                "1.0.0.1 #cloudflare-dns.com"
            ];

            FallbackDNS = "";
            Domains = "~.";
            DNSSEC = "allow-downgrade";
            DNSOverTLS = "yes";
        };
    };

    environment.etc."dnssec-trust-anchors.d/custom.negative".text = ''
        altcha.org
        git.unistra.fr
        gitlab.u-strasbg.fr
    '';

    # Firefox Proxy
    environment.etc."proxy.pac".text = ''
        function FindProxyForURL(url, host) {
            if (
                host == "seb.amicalecore.org" ||
                host == "pma.amicalecore.org"
            ) {
                return "SOCKS5 127.0.0.1:1056";
            }

            return "DIRECT";
        }
    '';

    # Custom Hosts
    networking.hosts = {
        "192.168.122.10" = [ "yunohost.local" "linkstack.local" ];
    };
}
