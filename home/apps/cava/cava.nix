{ pkgs, ... }: {
  programs.cava = {
    enable = true;
  };

  xdg.configFile."cava" = {
    source = ./cava;
    recursive = true;
  };
}
