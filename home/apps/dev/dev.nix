{ pkgs, ... }: {
  home.packages = with pkgs; [
      fastfetch htop rustup gcc pkg-config openssl cargo-expand cargo-edit
      jetbrains.rust-rover obsidian bibata-cursors
  ];

  
  home.sessionVariables = {
        CARGO_HOME = "$HOME/.cargo";
        GTK_THEME = "Adwaita-dark";
        PATH = "$HOME/.cargo/bin:$PATH";
  };


}
