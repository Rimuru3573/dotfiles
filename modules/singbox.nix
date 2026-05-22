{ config, lib, pkgs, ... }:

{
  services.sing-box = {
    enable = true;
    settings = {
      log = {
        level = "info";
      };
      inbounds = [
        {
          type = "tun";
          tag = "tun-in";
          address = [
            "172.19.0.1/30"
            "fdfe:dcba:9876::1/126"
          ];
          mtu = 1492;
          auto_route = true;
          strict_route = true;
          stack = "system";
        }
        {
          type = "mixed";
          tag = "mixed-in";
          listen = "127.0.0.1";
          listen_port = 2080;
        }
      ];
      outbounds = [
        {
          tag = "proxy";
          type = "vless";
          server = "77.91.79.75";
          server_port = 443;
          uuid = "6469dda8-adb4-4f39-90fe-39c629bc7934";
          flow = "";
          tls = {
            enabled = true;
            server_name = "www.microsoft.com";
            utls = {
              enabled = true;
              fingerprint = "random";
            };
            reality = {
              enabled = true;
              public_key = "WbGdDqSU3lou3MGUkXiT4Lnr6qvLd2hvaOLWG3T7T0M";
              short_id = "780d";
            };
          };
          transport = {
            type = "tcp";
          };
        }
        {
          type = "direct";
          tag = "direct";
        }
      ];
      route = {
        auto_detect_interface = true;
        rules = [
          {
            ip_is_private = true;
            outbound = "direct";
          }
        ];
        final = "proxy";
      };
    };
  };
}
