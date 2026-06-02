{ pkgs, ... }: {
  nixpkgs.config.allowUnfree = true;
  
  # Install firefox.
  programs.firefox.enable = true;
#  programs.v2rayn.enable = true;
 
  # Use latest kernel.  # $ nix search wget
  environment.systemPackages = with pkgs; [
      wget git curl wget kitty throne hyprpaper nautilus direnv nftables unzip
      grim slurp wl-clipboard
  ];

  fonts.packages = with pkgs; [
    font-awesome roboto noto-fonts liberation_ttf nerd-fonts.meslo-lg nerd-fonts.symbols-only
  ];
}
