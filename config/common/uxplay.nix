{ pkgs, ...}:{

  # Open ports
  networking.firewall.allowedTCPPorts = [7000 7001 7100];
  networking.firewall.allowedUDPPorts = [5353 6000 6001 7011];

  # enable discovery
  services.avahi = {
    enable = true;
    nssmdns4 = true; #printing
    openFirewall = true; #make sure they are open
    settings.publish = {
      disable-publishing = false;
      publish-adresses = true;
      publish-workstation = true;
      disable-user-services-publishing = false;
      publish-domain = true;
    };
  };

  environment.systemPackages = with pkgs; [uxplay];
}
