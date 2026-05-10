{ config, lib, pkgs, ... }: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    # Интеграция с Oh My Zsh для плагинов
    oh-my-zsh = {
      enable = true;
      plugins = [ "git" "sudo" "docker" "python" "rust" ];
    };

    initContent = lib.mkBefore ''
      # Настройки p10k должны быть в самом верху
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
      source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    '';
  };

  # Добавляем сам пакет темы в список пакетов пользователя
  home.packages = with pkgs; [
    zsh-powerlevel10k
    meslo-lgs-nf # Рекомендованный шрифт для p10k
  ];
}
