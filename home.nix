{ pkgs, inputs, ...}:

{


  home.username = "rei";
  home.homeDirectory = "/home/rei";
  home.packages = with pkgs; [
    # utils
    hunspell
    hunspellDicts.en_US-large
    flameshot
    dconf-editor
    realvnc-vnc-viewer
    gnome-tweaks
    ulauncher
    yt-dlp
    jamesdsp-pulse
    bottles-unwrapped
    fsearch
    albert
    qgis
    android-studio-full
    dconf-editor
    nmap
    noisetorch

    #Command
    zip
    unzip
    ffmpeg
    eza
    dust
    duf
    zoxide
    ripgrep
    curlie
    poppler-utils
    
    #wine
    wineWowPackages.stable
    winetricks

    #media
    obs-studio
    vlc
    haruna

    #system
    htop
    sushi
    wezterm
    yazi
    bottom
    taskwarrior3

    # programing-lang
    rustup
    gcc
    python3
    javaPackages.compiler.openjdk21

    # learn
    anki

    # creating
    audacity
    blender
    zrythm
    vital
    musescore
    inkscape-with-extensions
    davinci-resolve
    gimp3-with-plugins
    krita
    fontforge
    
    # work
    libreoffice
    vimPlugins.typst-preview-nvim
    notion-app
    obsidian
    logseq

    # typst
    typst
    tinymist

    # entertainment
    discord
    steam
  ];

  programs = {
    vivaldi = {
      enable = true;
      extensions = [
        "ponfpcnoihfmfllpaingbgckeeldkhle"
        "ioimlbgefgadofblnajllknopjboejda"
        "elfdpkmfllnhhgnicaaeacbilcallpbd"
      ];
    };
  };

  services.fusuma = {
    enable = true;
    extraPackages = with pkgs; [xdotool];
    settings = {
      threshold = {
        swipe = 0.75;
        pinch = 0.5;
      };
      interval = {
        swipe = 0.2;
        pinch = 0.2;
      };
      swipe = {
        "3" = {
          left = {
            command = "xdotool key alt+Shift+Tab";
          };
          right = {
            command = "xdotool key alt+Tab";
          };
        };
        "4" = {
          left = {
            command = "xdotool key ctrl+Alt+Left";
          };
          right = {
            command = "xdotool key ctrl+Alt+Right";
          };
        };
      };
      pinch = {
        "in" = {
          command = "xdotool keydown ctrl click 4 keyup ctrl";
        };
        "out" = {
          command = "xdotool keydown ctrl click 5 keyup ctrl ";
        };
      };
    };
  };

  programs = {
    starship = {
      enable = true;
      enableZshIntegration = true;
    };

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      shellAliases = {
        ll = "eza --icons auto -alh --group-directories-first --git-repos --time-style iso";
        lt = "eza --icons auto -alh -T -L 2 --group-directories-first --time-style iso";
        update = "git add . && git commit -m 'update files' && sudo nixos-rebuild switch --flake .";
        dust = "dust -d 2";
        econf = "cd ~/.dotfiles/ && vi ~/.dotfiles/configuration.nix";
        ehome = "cd ~/.dotfiles/ && vi ~/.dotfiles/home.nix";
        upgrade = "sudo nix-channel --update && sudo nixos-rebuild switch --upgrade";
      };
    };

    bat = {
      enable = true;
      extraPackages = with pkgs.bat-extras; [
      batdiff
      batwatch
      ];
    };
  };

  xdg.mimeApps = {
    enable = true;

    defaultApplications = {
      "text/html" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/http" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/https" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/about" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/unknown" = ["vivaldi-stable.desktop"];
      "x-scheme-handler/settings" = ["io.elementary.settings.desktop"];
      "inode/directory" = ["yazi.desktop"];
      "application/pdf" = ["vivaldi-stable.desktop"];
    };
  };

  home.stateVersion = "25.11";
  programs.home-manager.enable = true;
}
