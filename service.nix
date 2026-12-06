{ pkgs, ... }: {
  environment.systemPackages = [ pkgs.curl pkgs.jq pkgs.git pkgs.go ];
  users.users.olcrtc = {
    isSystemUser = true;
    group = "olcrtc";
  };
  users.groups.olcrtc = {};
  systemd.services.olcrtc = {
    description = "Experimental WebRTC conference VPN exit";
    after = [ "network-online.target" ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];
    unitConfig.ConditionPathExists = [ "/opt/olcrtc/bin/olcrtc" "/etc/olcrtc/server.yaml" ];
    serviceConfig = {
      User = "olcrtc";
      Group = "olcrtc";
      ExecStart = "/opt/olcrtc/bin/olcrtc /etc/olcrtc/server.yaml";
      Restart = "on-failure";
      RestartSec = 10;
      NoNewPrivileges = true;
      PrivateTmp = true;
      ProtectHome = true;
    };
  };
}
