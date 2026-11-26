{ config, ... }:

{
  sops.secrets.corefile = {
    mode = "0644";
    format = "binary";
    sopsFile = ./secrets/Corefile;
    restartUnits = [ "coredns.service" ];
  };

  services.coredns = {
    enable = true;
    config = ''
      import ${config.sops.secrets.corefile.path}
    '';
  };

  services.resolved = {
    enable = true;

    settings.Resolve = {
      DNS = [ "127.0.0.1" ];
      Domains = [ "~home.arpa" ];
    };
  };

  networking.firewall.interfaces.tailscale0 = {
    allowedUDPPorts = [ 53 ];
    allowedTCPPorts = [ 53 ];
  };

  boot.kernel.sysctl."net.ipv4.ip_nonlocal_bind" = 1;
}
