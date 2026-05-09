{ pkgs, ... }: {
  programs.vscode = {
      enable = true;
      profiles.default.extensions = with pkgs.vscode-extensions; [
          rust-lang.rust-analyzer
          tamasfe.even-better-toml
          serayuzgur.crates
          pkgs.vscode-extensions.jdinhlife.gruvbox
      ];
      
      profiles.default.userSettings = {
          "editor.fontFamily" = "'JetBrainsMono Nerd Font', 'monospace'";
          "editor.fontSize" = 13;
          "terminal.integrated.fontFamily" = "JetBrainsMono Nerd Font";
          "editor.semanticHighlighting.enabled" = true;
      }; 
  };
}
