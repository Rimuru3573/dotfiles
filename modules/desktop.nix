{ pkgs, ... }: {
  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland sessi>
  services.xserver.enable = true;
  
  # Kde settings
#  services.desktopManager.plasma6.enable = false;
#  environment.plasma6.excludePackages = with pkgs.kdePackages; [
#      okular discover kate ark spectacle
#  ];
  # Niri
  # programs.niri.enable = false;
  
  xdg.portal = {
      enable = true;
      extraPortals = [ pkgs.xdg-desktop-portal-hyprland pkgs.xdg-desktop-portal-gtk ];
      config.common.default = "*";
  };

  # Hyprland
  programs.hyprland.enable = true;

#  services.displayManager.sddm.enable = true;
  # Sddm
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true; # Важно для плавности в Hyprland сессии
    theme = "catppuccin-sddm-corners"; # Или другая тема, которая тебе нравится
    package = pkgs.kdePackages.sddm; # Используем версию от Qt6 для свежести
 
    extraPackages = [
      pkgs.kdePackages.qt5compat
      pkgs.kdePackages.qtdeclarative
      pkgs.kdePackages.qtsvg
    ];
  };

  environment.systemPackages = [
    pkgs.catppuccin-sddm-corners
  ];




  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us,ru";
    variant = "";
    options = "grp:alt_shift_toggle";
  };
}
