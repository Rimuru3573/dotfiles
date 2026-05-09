{ pkgs, ... }: {
  home.packages = with pkgs; [
      fastfetch htop rustup gcc pkg-config openssl cargo-expand cargo-edit
      jetbrains.rust-rover obsidian bibata-cursors v2rayn xray
  ];

  home.file.".local/share/v2rayN/bin/xray" = {
    source = "${pkgs.xray}/bin/xray";
  };

  home.sessionVariables = {
        CARGO_HOME = "$HOME/.cargo";
        PATH = "$HOME/.cargo/bin:$PATH";
  };


}
