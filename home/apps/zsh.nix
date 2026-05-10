{ pkgs, ... }: {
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

    # Подключаем Powerlevel10k
    initExtraFirst = ''
      # Подгружаем файл настройки темы, если он есть
      [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
    '';

    # Этот блок заменяет стандартную установку темы
    initExtra = ''
      source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    '';
  };

  # Добавляем сам пакет темы в список пакетов пользователя
  home.packages = with pkgs; [
    zsh-powerlevel10k
    meslo-lgs-nf # Рекомендованный шрифт для p10k
  ];
}
