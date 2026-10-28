{ lib, pkgs, config, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
      ./nixvim.nix
      ./nix-ld.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_zen;
  boot.kernelParams = ["acpi_mask_gpe=0x04" "amdgpu.dcdebugmask=0x600" "amdgpu.sg_display=0" "video=DP-7:2560x1600@60"]; 
  boot.kernelModules = ["uinput" "vboxdrv" "vboxnetadp" "vboxnetflt"];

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
    fcitx5.waylandFrontend = true;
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


/** plasma6 configs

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
**/

  programs.niri.enable = true;

  services = {
    displayManager = {
      defaultSession = "niri";
      sddm = {
        enable = true;
        wayland.enable = true;
      };
    };

    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${config.programs.niri.package}/bin/niri-session";
          user = "rei";
        };
      };
    };
    gnome.gnome-keyring.enable = true;
  };

  security.pam.services = {
    greetd.enableGnomeKeyring = true;
    greetd-password.enableGnomeKeyring = true;
    login.enableGnomeKeyring = true;
  };

  security.pam.loginLimits = [
    {
      domain = "@audio";
      item = "memlock";
      type = "-";
      value = "unlimited";
    }
    {
      domain = "@audio";
      item = "rtprio";
      type = "-";
      value = "99";
    }
    {
      domain = "@audio";
      item = "nice";
      type = "-";
      value = "-19";
    }
  ];

  security.polkit.enable = true;

  systemd.services."systemd-backlight@leds:asus::kbd_backlight.service".enable = lib.mkForce false;

  services.dbus.implementation = "dbus";

  security.rtkit.enable = true;

  services.upower.enable = true;

  services.tuned.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gnome pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-wlr ];
    config.common.default = [ "gnome" ];
  };

  services.dbus = {
    enable = true;
    packages = [ pkgs.gnome-keyring pkgs.gcr pkgs.xdg-desktop-portal pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-gnome pkgs.xdg-desktop-portal-wlr ];
  };

/**
  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-gnome ];
    config.common.default = ["gnome"];
    config.common."org.freedesktop.impl.portal.FileChooser" = ["gtk"];
  };

  services.dbus.enable = true;

  services.dbus.packages = [ pkgs.gnome-keyring pkgs.gcr pkgs.xdg-desktop-portal pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-gnome ];

  security.wrappers.gpu-screen-recorder = {
    owner = "root";
    group = "root";
    capabilities = "cap_sys_admin+ep";
    source = "${pkgs.gpu-screen-recorder}/bin/gpu-screen-recorder";
  };
  **/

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
    enable32Bit = true;
    extraPackages = with pkgs; [
      rocmPackages.clr.icd
      libva-vdpau-driver
      mesa
      ];
  };

  hardware.bluetooth.enable = true;


/**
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
  **/

  users.defaultUserShell = pkgs.zsh;
  users.users.rei = {
    isNormalUser = true;
    extraGroups = ["wheel" "audio" "video" "networkmanager" "kvm" "libvirtd" "docker" "disk"];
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
    xwayland
    xwayland-satellite
    xrandr
    dpkg
    qemu_full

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

  systemd.tmpfiles.rules = [ "L+ /var/lib/qemu/firmware - - - - ${pkgs.qemu}/share/qemu/firmware" ];

  virtualisation.virtualbox.guest = {
    enable = true;
    draganddrop = true;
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
    permittedInsecurePackages = [
      "electron-41.9.1"
    ];
  };


  programs = {
    zsh.enable = true;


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

  system.stateVersion = "26.05"; # Did you read the comment?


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
