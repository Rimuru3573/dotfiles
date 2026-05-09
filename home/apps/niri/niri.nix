{ pkgs, ... }: {
  # Необходимый софт для работы в Niri
  home.packages = with pkgs; [
    waybar           # Панель
    wofi             # Меню запуска
    swaybg           # Обои
    wl-clipboard     # Буфер обмена
    xwayland-satellite # Для запуска X11-приложений (старый софт/игры)
  ];

  xdg.configFile."niri/config.kdl".text = ''
    // --- ПЕРЕМЕННЫЕ ОКРУЖЕНИЯ (NVIDIA + WAYLAND) ---
    environment {
        LIBVA_DRIVER_NAME "nvidia"
        __GLX_VENDOR_LIBRARY_NAME "nvidia"
        GBM_BACKEND "nvidia-drm"
        WLR_NO_HARDWARE_CURSORS "1" // Чтобы курсор не исчезал
        ELECTRON_OZONE_PLATFORM_HINT "auto" // Для VS Code на Wayland
        QT_QPA_PLATFORM "wayland"
        GDK_BACKEND "wayland,x11"
        MOZ_ENABLE_WAYLAND "1"
    }

    // --- АВТОЗАПУСК ---
    spawn-at-startup "waybar"
    spawn-at-startup "xwayland-satellite"
    // ЗАМЕНИ ПУТЬ на свои обои!
    spawn-at-startup "swaybg" "-m" "fill" "-i" "home/rimu/Pictures/wallpaper.jpg"

    // --- ВВОД И РАСКЛАДКА ---
    input {
        keyboard {
            xkb {
                // Английский ПЕРВЫМ, чтобы Mod+T всегда работал
                layout "us,ru"
                options "grp:alt_shift_toggle"
            }
        }
        touchpad {
            tap
            natural-scroll
        }
        cursor {
            hide-when-typing
        }
    }

    // --- МОНИТОР ---
    output "eDP-1" {
        mode "1920x1080@60"
        scale 1.0
    }

    // --- ЛЕЙАУТ ---
    layout {
        gaps 14
        center-focused-column "on-overflow"
        
        preset-column-widths {
            proportion 0.33333
            proportion 0.5
            proportion 0.66667
        }
        default-column-width { proportion 0.5; }
    }

    // --- АНИМАЦИИ (ПРУЖИНЫ) ---
    animations {
        // Мягкое появление окон
        window-open {
            duration-ms 250
            curve "ease-out-expo"
        }
        window-close {
            duration-ms 200
            curve "ease-in-out-cubic"
        }
        // Физика движения ленты (скролл окон)
        horizontal-view-movement {
            spring damping-ratio=1.0 stiffness=800 epsilon=0.0001
        }
        // Изменение размера
        window-resize {
            spring damping-ratio=1.0 stiffness=800 epsilon=0.0001
        }
    }

    // --- ГОРЯЧИЕ КЛАВИШИ ---
    binds {
        // Системные
        Mod+Shift+E { quit; }
        Mod+Q { close-window; }
        Mod+Shift+Slash { show-hotkey-overlay; }

        // Программы
        Mod+T { spawn "kitty"; }
        Mod+D { spawn "wofi" "--show" "drun"; }
        Mod+B { spawn "firefox"; }
        Mod+S { screenshot; }

        // Навигация (Стрелочки)
        Mod+Left  { focus-column-left; }
        Mod+Right { focus-column-right; }
        Mod+Up    { focus-window-up; }
        Mod+Down  { focus-window-down; }

        // Перемещение окон
        Mod+Shift+Left  { move-column-left; }
        Mod+Shift+Right { move-column-right; }
        Mod+Shift+Up    { move-window-up; }
        Mod+Shift+Down  { move-window-down; }

        // Рабочие столы (1-9)
        Mod+1 { focus-workspace 1; }
        Mod+2 { focus-workspace 2; }
        Mod+3 { focus-workspace 3; }
        Mod+4 { focus-workspace 4; }
        Mod+5 { focus-workspace 5; }
        Mod+6 { focus-workspace 6; }
        Mod+7 { focus-workspace 7; }
        Mod+8 { focus-workspace 8; }
        Mod+9 { focus-workspace 9; }
        
        Mod+Shift+1 { move-column-to-workspace 1; }
        Mod+Shift+2 { move-column-to-workspace 2; }
        Mod+Shift+3 { move-column-to-workspace 3; }
        Mod+Shift+4 { move-column-to-workspace 4; }
        Mod+Shift+5 { move-column-to-workspace 5; }
        Mod+Shift+6 { move-column-to-workspace 6; }
        Mod+Shift+7 { move-column-to-workspace 7; }
        Mod+Shift+8 { move-column-to-workspace 8; }
        Mod+Shift+9 { move-column-to-workspace 9; }

        // Управление размером
        Mod+Minus { set-column-width "-10%"; }
        Mod+Equal { set-column-width "+10%"; }
        Mod+F { fullscreen-window; }
        Mod+C { center-column; }
    }

    // --- ПРАВИЛА ОКОН ---
    window-rule {
        match app-id=r#"firefox"#
        match app-id=r#"code"#
        match app-id=r#"kitty"#
        open-maximized true
    }

    window-rule {
        match title=r#".*(Open|Save|Select|File).*"#
        match app-id=r#"org\.kde\.polkit-kde-authentication-agent-1"#
        open-floating true
    }

    window-rule {
        match is-active=false
        opacity 0.95
    }

    window-rule {
        geometry-corner-radius 0
        clip-to-geometry true
    }
  '';
}
