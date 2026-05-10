{ pkgs, ... }: {
  imports = [
      ./apps/kitty/kitty.nix
      ./apps/git.nix
      ./apps/dev/dev.nix
      ./apps/dev/vscode.nix
#      ./apps/niri/niri.nix
      ./apps/waybar/waybar.nix
      ./apps/rofi/rofi.nix
      ./apps/fastfetch/fastfetch.nix
      ./apps/cava/cava.nix
      ./apps/zsh.nix
      ./hyprland/hyprland.nix
  ];

  # Cursor  
  home.pointerCursor = {
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;
  };

  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark"; # Стандартная качественная темная тема
      package = pkgs.gnome-themes-extra;
    };

    iconTheme = {
      name = "Adwaita";
      package = pkgs.adwaita-icon-theme;
    };

    cursorTheme = {
      package = pkgs.bibata-cursors;
      name = "Bibata-Modern-Ice";
    };
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk"; # Заставляет Qt косить под настройки GTK
    style.name = "adwaita-dark";
  };




  # Throne
#  xdg.desktopEntries.throne-root = {
#    name = "Throne (Root)";
#    genericName = "VPN Client";
#    # Используем pkexec для графического запроса пароля
#    # env QT_QPA_PLATFORM=wayland принудительно запускает на Wayland
#    exec = "pkexec env QT_QPA_PLATFORM=wayland Throne --escape";
#    icon = "throne"; # Если есть иконка
#    terminal = false;
#    categories = [ "Network" ];
#  };


  home.stateVersion = "25.11";



}
