{ ... }: {
  networking.hostName = "nixos"; # Define your hostname.

  # networking.wireless.enable = true;  # Enables wireless supp>

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port>
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.do>

  # Enable networking
  networking.networkmanager.enable = true;

}
