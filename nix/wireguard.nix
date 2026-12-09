{ pkgs, ... }:

{
  networking.firewall.trustedInterfaces = [ "wg0" ];

  networking.wg-quick.interfaces.wg0 = {
    autostart = true;
    configFile = "/etc/secrets/wg0.conf";
  };
}
