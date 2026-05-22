# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ../../modules/boot.nix
      ../../modules/network.nix
      ../../modules/locale.nix
      ../../modules/desktop.nix
      ../../modules/hardware-services.nix
      ../../modules/user.nix
      ../../modules/packages.nix
      ../../modules/firewall.nix
#      ../../modules/singbox.nix
#      <home-manager/nixos>
    ];

#  home-manager = {
#      useGlobalPkgs = true;
#      useUserPackages = true;
#      users.rimu = import ../../home/home.nix;
#  };

  # Nvidia
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
      modesetting.enable = true; # Обязательно для Wayland/Niri
      open = true; # Ставь true, если у тебя серия 1660 или новее
      nvidiaSettings = true;
  };


  nix.settings.experimental-features = [ "nix-command" "flakes" ];


  # Throne

  programs.throne = {
    enable = true;
    tunMode = {
      enable = true;
    };
  };

#  security.polkit.extraConfig = ''
#    polkit.addRule(function(action, subject) {
#      if (action.id == "org.freedesktop.policykit.exec" &&
#          action.lookup("program") == "/run/current-system/sw/bin/Throne") {
#        return polkit.Result.YES;
#      }
#    });
#  '';
  


  system.stateVersion = "25.11"; 
}
