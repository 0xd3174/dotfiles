{ pkgs, ... }:

let
  capabilities = [
    "CAP_NET_ADMIN" # TUN device creation and routing table setup
    "CAP_NET_RAW" # Raw sockets and ICMP ping handling
    "CAP_NET_BIND_SERVICE" # Bind to privileged ports (<1024)
    "CAP_SYS_PTRACE" # Read /proc/<pid>/fd to match process names
    "CAP_DAC_READ_SEARCH" # Traverse directories and read config symlinks (/etc/secrets)
    "CAP_DAC_OVERRIDE" # Bypass permission checks on config files
  ];
in
{
  systemd.services.mihomo = {
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];


    serviceConfig = {
      Type = "simple";

      LimitNPROC = 500;
      LimitNOFILE = 1000000;

      CapabilityBoundingSet = builtins.concatStringsSep " " capabilities;
      AmbientCapabilities = builtins.concatStringsSep " " capabilities;

      Restart = "always";
      RestartSec = 1;

      ExecStart = "${pkgs.mihomo}/bin/mihomo -d /etc/mihomo -f /etc/secrets/config.yaml";
      ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
    };
  };
}
