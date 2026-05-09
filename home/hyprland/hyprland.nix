{ pkgs, ... }: {
  wayland.windowManager.hyprland = {
    enable = true;
    
    systemd.enable = true;
    xwayland.enable = true;

    extraConfig = ''
     # Intentionally left empty - config sourced from another module
    '';
  };

  home.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    WLR_NO_HARDWARE_CURSORS = "1";
    NIXOS_OZONE_WL = "1"; # Заставляет Electron-приложения (VS Code) лететь на Wayland
  };
  
  xdg.configFile."hypr" = {
    source = ./hypr;
    recursive = true;
  };
}
