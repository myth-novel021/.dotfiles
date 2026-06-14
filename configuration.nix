{ lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_zen;
  boot.kernelParams = ["acpi_mask_gpe=0x04" "amdgpu.dcdebugmask=0x600" "amdgpu.sg_display=0" "video=DP-7:2560x1600@60"]; 
  boot.kernelModules = ["uinput"];


  nixpkgs.overlays = [
    (self: super: {
      linux-firmware = super.linux-firmware.overrideAttrs (oldAttrs: {
        version = "20250410";
        src = pkgs.fetchzip {
          url = "https://cdn.kernel.org/pub/linux/kernel/firmware/linux-firmware-20250410.tar.xz ";
          hash = "sha256-aQdEl9+7zbNqWSII9hjRuPePvSfWVql5u5TIrGsa+Ao=";
        };
      });
    })
  ];

  networking.networkmanager.enable = true;
  networking.firewall = {
    enable = true;
  };

  time.timeZone = "Asia/Tokyo";
  
  i18n.defaultLocale = "en_US.UTF-8";
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = with pkgs; [
      fcitx5-mozc
      fcitx5-mozc-ut
      fcitx5-gtk
    ];
  };

  fonts = {
    packages = with pkgs; [
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-cjk-sans-static
      noto-fonts-cjk-serif
      noto-fonts-cjk-serif-static
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
      migu
      corefonts
      udev-gothic-nf
    ];

    fontDir.enable = true;
    fontconfig = {
      defaultFonts = {
        serif = ["Noto Serif CJK JP" "Noto Color Emoji"];
        sansSerif = ["Noto Sans CJK JP" "Noto Color Emoji"];
        monospace = ["UDEV Gothic NF" "JetBrainsMono NerdFont" "Noto Color Emoji"];
        emoji = ["Noto Color Emoji"];
      };
    };
  };

  hardware.bluetooth.enable = true;

  services = {
    desktopManager.plasma6 = {
      enable = true;
      enableQt5Integration = true;
    };
    displayManager = {
      defaultSession = "plasma";
      sddm = {
        enable = true;
        wayland.enable = true;
      };
    };
    power-profiles-daemon.enable = false;
  };


  boot.initrd.systemd.enable = true;
  systemd.services.plasmalogin.serviceConfig.KeyringMode = "inherit";
  security.pam.services.plasmalogin-autologin.rules.auth = {
    systemd_loadkey = {
      order = 0;
      control = "optional";
      modulePath = "${pkgs.systemd}/lib/security/pam_systemd_loadkey.so";
    };
    plasmalogin = {
      order = 1;
      control = "include";
      modulePath = "plasmalogin";
    };
  };

  environment.plasma6.excludePackages = with pkgs.kdePackages; [
    aurorae
    plasma-browser-integration
    konsole
    (lib.getBin qttools)
    ark
    elisa 
    gwenview
    okular
    kate 
    ktexteditor
    khelpcenter
    spectacle
    ffmpegthumbs
  ];

  systemd.services."systemd-backlight@leds:asus::kbd_backlight.service".enable = lib.mkForce false;

  services.dbus.implementation = "dbus";

  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    jack.enable = true;
  };

  services.libinput.enable = true;

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      rocmPackages.clr.icd
    ];
  };

  services.tlp = {
    enable = true;
    settings = {
  
      RADEON_DPM_STATE_ON_AC = "performance";
      RADEON_DPM_STATE_ON_BAT = "balanced";

      PLATFORM_PROFILE_ON_BAT = "low-power";

      CPU_SCALING_GOVERNOR_ON_AC = "performance";
      CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
   
      CPU_ENERGY_PERF_POLICY_ON_BAT = "power";
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";

      CPU_MIN_PERF_ON_AC = 0;
      CPU_MAX_PERF_ON_AC = 100;
      CPU_MIN_PERF_ON_BAT = 0;
      CPU_MAX_PERF_ON_BAT = 50;

      START_CHARGE_THRESH_BAT0 = 80;
      STOP_CHARGE_THRESH_BAT0 = 95; 
      START_CHARGE_THRESH_BAT1 = 80;
      STOP_CHARGE_THRESH_BAT1 = 95; 
 
    };
  };   

  users.defaultUserShell = pkgs.zsh;
  users.users.rei = {
    isNormalUser = true;
    extraGroups = ["wheel" "audio" "networkmanager" "kvm" "libvirtd" "docker" "disk"];
  };

  environment.systemPackages = with pkgs; [
    brightnessctl
    xclip
    virt-manager
    spice-gtk
    virtio-win
    docker
    docker-compose
    freerdp

    # dependencies
    python313Packages.google
    python313Packages.pytz
    python313Packages.pint
    python313Packages.simpleeval
    python313Packages.requests
    python313Packages.parsedatetime
    python313Packages.google-api-python-client
    python313Packages.google-auth-oauthlib
    python313Packages.pydbus
    python313Packages.pygobject3
    python313Packages.babel
  ];

  virtualisation.libvirtd = {
    enable = true;
    qemu = {
      package = pkgs.qemu_kvm;
      runAsRoot = true;
      swtpm.enable = true;
    };
    onBoot = "ignore";
    onShutdown = "shutdown";
  };

  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      experimental = true;
      userland-proxy = false;
      ipv6 = true;
      "fixed-cidr-v6" = "fd00::/80";
    };
  };

  virtualisation.spiceUSBRedirection.enable = true;



  nixpkgs.config = {
    allowUnfree = true;
    allowUnsupportedSystem = true;
  };


  programs = {
    zsh.enable = true;

    nixvim = {
      enable = true;
      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
        "barbar.nvim"
      ]; 
      nixpkgs.useGloalPackages = true;
      version.enableNixpkgsReleaseCheck = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;

      clipboard.providers.xclip.enable = true;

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
          key = "<C-o>";
          action = ":Oil --float<CR>";
          mode = ["n"];
        }
        {
          key = "<C-d>";
          action = ":Obsidian template TODO<CR>";
          mode = ["n"];
        }
        {
          key = "<C-s>";
          action = ":Obsidian template schedule<CR>";
          mode = ["n"];
        }
        {
          key = "<C-c>";
          action = ":Obsidian template scrap<CR>";
          mode = ["n"];
        }
        {
          key = "<C-n>";
          action = ":Obsidian template knowledge<CR>";
          mode = ["n"];
        }
        {
          key = "<C-a>";
          action = ":Obsidian template archive<CR>";
          mode = ["n"];
        }
        {
          key = "<C-p>";
          action = ":Obsidian template link<CR>";
          mode = ["n"];
        }
        {
          key = "<C-y>";
          action = ":Obsidian today<CR>";
          mode = ["n"];
        }
        {
          key = "<C-f>";
          action = ":Telescope live_grep<CR>";
          mode = ["n"];
        }
        {
          key = "<C-g>";
          action = ":Telescope find_files<CR>";
          mode = ["n"];
        }
        {
          key = "<C-j>";
          action = "<C-w>j";
          mode =["n"];
        }
        {
          key = "<C-k>";
          action = "<C-w>k";
          mode =["n"];
        }
        {
          key = "<C-l>";
          action = "<C-w>l";
          mode =["n"];
        }
        {
          key = "<C-h>";
          action = "<C-w>h";
          mode =["n"];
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
        lsp-lines.enable = true;
        trouble = {
          enable = true;
          settings = {
            auto_close = true;
            auto_preview = true;
            auto_refresh = true;
            follow = true;
            indent_guides = true;

          };
        };
        lsp = {
          enable = true;
          servers = {
            nixd.enable = true;
            marksman.enable = true;
            ccls.enable = true;
          };
        };
        cmp = {
          enable = true;
          autoEnableSources = true;
          settings = {
            sources = [
              { name = "nvim_lsp"; }
              { name = "path"; }
              { name = "buffer"; }
            ];
            mapping = {
              "<C-Space>" = "cmp.mapping.complete()";
              "<C-e>" = "cmp.mapping.close()";
              "<CR>" = "cmp.mapping.confirm({ select = true })";
              "<S-Tab>" = "cmp.mapping(cmp.mapping.select_prev_item(), {'i', 's'})";
              "<Tab>" = "cmp.mapping(cmp.mapping.select_next_item(), {'i', 's'})";
            };
          };
        };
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
          ensureInstalled = "all";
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
        obsidian = {
          enable = true;
          settings = {
            legacy_commands = false;
            frontmatter = {
              enable = false;
              /*
              func.__raw = ''
                function(note)
                  if note.metadata ~= nil and not vim.tbl_isempty(note.metadata) then
                    return note.metadata
                  end

                  local out = { 
                    title = note.title or "", 
                    tags = {} 
                  }

                  if _G._last_obsidian_tags then
                    out.tags = vim.fn.deepcopy(_G._last_obsidian_tags)
                  end

                  return out
                end
              '';
              */
            };
            note_id_func.__raw = ''
              function(title)
                return tostring(os.date("%Y%m%d_%H%M%S"))
              end
            '';
            completion = {
              nvim_cmp = true;
            };
            workspaces = [
              {
                name = "default";
                path = "/home/rei/Documents/Obsidian";
              }
            ];
            templates = {
              folder = "Template";
              date_format = "%Y-%m-%d";
              time_format = "%H:%M";
            };
            daily_notes = {
              folder = "/";
              date_format = "Diary-%Y-%m-%d";
              template = "diary.md";
            };
          };
          /*
          extraConfigLua = ''
            _G._last_obsidian_tags = {}

            vim.api.nvim_create_autocmd({"BufEnter", "BufWritePost"}, {
              pattern = "*.md",
              callback = function()
                local ok, obsidian = pcall(require, "obsidian")
                if not ok then return end

                local client = obsidian.get_client()
                if not client then return end

                -- 現在のバッファのノート情報を取得
                local note = client:get_current_note()
                if note and note.tags then
                  _G._last_obsidian_tags = vim.fn.deepcopy(note.tags)
                end
              end,
            })
          '';
          */
        };
      };
    };

    git = {
      enable = true;
      config = {
        init.defaultBranch = "main";
      };
    };

    wireshark.enable = true;


    nix-ld.enable = true;
    steam.enable = true;
  };

  programs.dconf.profiles.user = {
    databases = [{
      settings = {
        "org/gnome/mutter" = {
          experimental-features = ["x11-randr-fractional-scaling"];
        };
      };
    }];
  };

  programs.mtr.enable = true;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
      AllowUsers = [ "rei" ];
    };
  };

  zramSwap = {
    enable = true;
    memoryPercent = 200;
  };

  system.stateVersion = "25.05"; # Did you read the comment?


  nix = {
    settings = {
      auto-optimise-store = true;
      experimental-features = ["nix-command" "flakes"];
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };
}
