{ pkgs, ... }: {
  boot.loader.grub = {
      enable = true;
      device = "nodev";
      efiSupport = true;
      useOSProber = true;
      theme = pkgs.catppuccin-grub.override {
        flavor = "mocha"; # Тёмная тема
      };
    
      # Чтобы GRUB не был растянутым и убогим на весь экран
      gfxmodeEfi = "1920x1080"; # Ставь свое разрешение

  };

  boot.loader.timeout = 30;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;
}
