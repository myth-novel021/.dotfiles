{ pkgs, inputs, ...}:

{
  imports = [
    ./nixvim.nix
  ]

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
    adb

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
#    nixvim = {
#      enable = true;
#      defaultEditor = true;
#      viAlias = true;
#      vimAlias = true;
#      colorschemes.catppuccin.enable = true;
#    };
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
      autosuggestions.enable = true;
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

        nixvim = {
      enable = true;
      version.enableNixpkgsReleaseCheck = false;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      colorschemes.catppuccin = {
        enable = true;
        settings.flavour = "macchiato";
      };

      autoCmd = [
        {
          event = "FileType";
          pattern = "nix";
          command = "setlocal tabstop=2 shiftwidth=2";
        }
      ];

      keymaps = [
        {
          key = "<M-h>";
          action = "[b";
          mode = ["n"];
        }
        {
          key = "<M-l>";
          action = "b]";
          mode = ["n"];
        }
        {
          key = "<C-o>";
          action = ":Oil --float<CR>";
        }
      ];

      opts = {
        fileencoding = "utf-8";
        encoding = "utf-8";
        hidden = true;
        autoread = true;
        autowriteall = true;
        swapfile = false;
        undofile = false;
        backup = false;
        cursorline = true;
        number = true;
        relativenumber = true;
        ruler = true;
        wrap = false;
        showmatch = true;
        showtabline = 2;
        shiftwidth = 4;
        tabstop = 4;
        expandtab = true;
        autoindent = true;
        smartindent = true;
        termguicolors = true;
        clipboard = "unnamedplus";
        wildmenu = true;
        laststatus = 2;
        showcmd = true;
      };

      plugins = {
        barbar.enable = true;
        lualine.enable = true;
        nvim-autopairs.enable = true;
        auto-save.enable = true;
        oil = {
          enable = true;
          settings = {
            float = {
              preview_split = "auto";
            };
          };
        };
        toggleterm = {
          enable = true;
          settings = {
            size = 100;
            open_mapping = "[[<C-t>]]";
            hide_numbers = true;
            shade_filetypes = {};
            shade_terminals = true;
            shading_factor = 2;
            start_in_insert = true;
            insert_mappings = true;
            persist_size = true;
            direction = "float";
            close_on_exit = true;
          };
        };
        lazygit.enable = true;
        telescope.enable = true;
        treesitter = {
          enable = true;
          grammarPackages = with pkgs.vimPlugins.nvim-treesitter-parsers; [
            zsh
            yaml
            xml
            vue
            vim
            typst
            typescript
            rst
            python
            php
            nix
            markdown
            lua
            json
            javascript
            java
            html
            csv
            css
            cpp
            c_sharp
            c
            bash
          ];
        };
        dashboard.enable = true;
        dropbar.enable = true;
        hlchunk = {
          enable = true;
          settings = {
            blank = {
              enable = false;
            };
            chunk = {
              chars = {
                horizontal_line = "─";
                left_bottom = "╰";
                left_top = "╭";
                right_arrow = "─";
                vertical_line = "│";
              };
              enable = true;
              exclude_filetypes = {
                lazyterm = true;
                neo-tree = true;
              };
              style = {
                fg = "#91bef0";
              };
              use_treesitter = true;
            };
            indent = {
              chars = [
                "│"
              ];
              exclude_filetypes = {
                lazyterm = true;
                neo-tree = true;
              };
              style = {
                fg = "#45475a";
              };
              use_treesitter = false;
            };
            line_num = {
              style = "#91bef0";
              use_treesitter = true;
            };
          };
        };
        treesitter-context = {
          enable = true;
          settings = {
            enable = true;
            multiwindow = false;
            max_lines = 0;
            min_window_height = 0;
            line_numbers = true;
            multiline_threshold = 20;
            trim_scope = "outer";
            mode = "cursor";
            separator = null;
            zindex = 20;
            on_attach = null;
          };
        };
        glance.enable = true;
        markview.enable = true;
        diffview.enable = true;
        web-devicons.enable = true;
        typst-vim.enable = true;
        typst-preview.enable = true;
      };
    };

    bat = {
      enable = true;
      extraPackages = with pkgs.bat-extras; [
      batdiff
      batwatch
      ];
    };
  }

  home.stateVersion = "25.11";
  programs.home-manager.enable = true;
}
