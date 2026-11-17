{ pkgs, inputs, ...}:

let 
  unstable = import inputs.nixpkgs-unstable {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };
in
{

  imports = [
    ./xdg-mime-apps.nix
  ];

  home.username = "rei";
  home.homeDirectory = "/home/rei";
  home.sessionVariables = {
    "QT_QPA_PLATFORM" = "wayland;xcb";
    "QT_QPA_PLATFORMTHEME" = "qt6ct";
    "QT_AUTO_SCREEN_SCALE_FACTOR" = "1";
  };

  home.packages = (with pkgs; [

    # niri + noctalia
    swaybg
    quickshell
    qt6Packages.qt6ct
    app2unit
    swaylock
    nautilus
    gpu-screen-recorder
    gpu-screen-recorder-gtk

    # utils
    qrencode
    tesseract
    hunspell
    hunspellDicts.en_US-large
    flameshot
    dconf-editor
    gnome-tweaks
    yt-dlp
    jamesdsp-pulse
    bottles-unwrapped
    fsearch
    qgis
    dconf-editor
    nmap
    noisetorch
    copyq
    piper-tts
    virtualbox
    wireshark
    (brave.override {
      commandLineArgs = "--password-store=basic";
     })
    chromium
    firefox
    easyeffects
    tigervnc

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
    git-lfs
    figlet
    aria2
    patchelf
    
    #wine
    wineWow64Packages.stable
    winetricks
    yabridge
    yabridgectl

    #media
    obs-studio
    vlc
    haruna
    qimgv

    #system
    htop
    sushi
    yazi
    bottom
    taskwarrior3
    ghostty

    # programing-lang
    rustup
    gcc
    python3
    javaPackages.compiler.openjdk21
    nodejs_24

    # learn
    anki

    # creating
    audacity
    blender
    zrythm
    ardour
    reaper
    vital
    musescore
    inkscape-with-extensions
    gimp3-with-plugins
    krita
    fontforge
    xournalpp
    friction-graphics
    
    # work
    libreoffice
    vimPlugins.typst-preview-nvim
    notion-app

    # typst
    typst
    tinymist

    # entertainment
    discord
    prismlauncher

    #dependecies

    alsa-lib
    fontconfig
    freetype
    curl
    stdenv.cc.cc

  ]) ++ (with unstable; [
    
    # utils
    winboat

  ]) ++ [
    inputs.noctalia.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];


  services.copyq.enable = true;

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
    swaylock.enable = true;
    fuzzel.enable = true;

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

    vscode = {
      enable = true;
    };

    wezterm = {
      enable = true;
      /**
      extraConfig = ''
        local wezterm = require("wezterm")
        local config = wezterm.config_builder()

        config.automatically_reload_config = true
        config.font_size = 13.5
        config.use_ime = true
        config.window_background_opacity = 0.8
        config.color_scheme = 'tokyonight-storm'
        config.window_decorations = "RESIZE"
        config.hide_tab_bar_if_only_one_tab = true
        config.font = wezterm.font("UDEV Gothic NFLG", {weight="Regular", stretch="Normal", style="Normal"})
        config.window_padding = {
          left = 0, 
          right = 0, 
          top = 0, 
          bottom = 0,
        }
        return config
      '';
      **/
    };
    obsidian = {
      enable = true;
      vaults.notes.target = "~/Documents/Obsidian/";
      defaultSettings.app = {
        alwaysUpdateLinks = true;
        spellcheck = true;
      };
    };
  };

  home.stateVersion = "25.11";
  home.enableNixpkgsReleaseCheck = false;
  programs.home-manager.enable = true;
}
        /**
        config.window_frame = {
          inactive_titlebar_bg = "none",
          active_titlebar_bg = "none",
        }
        config.window_background_gradient = {
          colors = {"#24283b"},
        }
        config.show_close_tab_button_in_tabs = false
        config.colors = {
          tab_bar = {
            inactive_tab_edge = "none",
          }
        }
        local SOLID_LEFT_ARROW = wezterm.nerdfonts.ple_lower_right_triangle
        local SOLID_RIGHT_ARROW = wezterm.nerdfonts.ple_lower_left_triangle
        wezterm.on("format-tab-title", function(tab, tabs, panes, config, hover, max_width)
          local background = "#c0caf5"
          local foreground = "#32344a"
          local edge_background = "none"
          if tab.is_active then
            background = "#9ece6a"
            foreground = "#32344a"
          end
          local edge_foreground = background
          local title = "  " .. wezterm.truncate_right(tab.active_pane.title, max_width - 1) .. "  "
          return{
            { Background = { Color = edge_background } },
            { Foreground = { Color = edge_foreground } },
            { Text = SOLID_LEFT_ARROW },
            { Background = { Color = background } },
            { Foreground = { Color = foreground } },
            { Text = title },
            { Background = { Color = edge_background } },
            { Foreground = { Color = edge_foreground } },
            { Text = SOLID_RIGHT_ARROW },
          }
        end)
        **/
