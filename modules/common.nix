{
  config,
  lib,
  pkgs,
  inputs,
  ...
}: {
  networking.networkmanager.enable = true;

  hardware = {
    bluetooth = {
      enable = true;
      powerOnBoot = true;
      settings = {
        Policy = {
          AutoEnable = "true";
        };
      };
    };
    enableAllFirmware = true;
    enableRedistributableFirmware = true;
  };

  nix = {
    settings = {
      cores = 8;
      max-jobs = 2;
      experimental-features = ["nix-command" "flakes"];
      auto-optimise-store = true;
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
  };

  time.timeZone = "America/Sao_Paulo";
  i18n.defaultLocale = "en_US.UTF-8";

  # Catppuccin Macchiato, usado pelo ly e pelos TTYs. O blackhole-macchiato.dur depende desta ordem
  console.colors = [
    "1e2030" # 0 mantle
    "ed8796" # 1 red
    "a6da95" # 2 green
    "eed49f" # 3 yellow
    "2c3d63" # 4 azul muito escuro
    "3d5485" # 5 azul escuro (no lugar do magenta)
    "8bd5ca" # 6 teal
    "7f90b5" # 7 azul acinzentado
    "5b6078" # 8 surface2
    "ee99a0" # 9 maroon
    "a6da95" # 10 green
    "f4dbd6" # 11 rosewater
    "5582dd" # 12 shade(blue, 0.8)
    "5a78b5" # 13 azul médio (no lugar do magenta claro)
    "91d7e3" # 14 sky
    "cad3f5" # 15 text
  ];

  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
  };

  services = {
    displayManager = {
      ly = {
        enable = true;
        settings = {
          bigclock = "en";
          bigclock_seconds = true;

          animation = "dur_file";
          dur_file_path = "${./ly/blackhole-macchiato.dur}";

          # O console só tem 16 cores: cada valor escolhe uma posição de console.colors
          bg = "0x00000000"; # 0: mantle
          fg = "0x00CAD3F5"; # 15: text
          border_fg = "0x00606AD7"; # 12: shade(blue, 0.8)
          error_bg = "0x00000000"; # 0: mantle
          error_fg = "0x00D76A6A"; # 9: maroon
        };
      };
    };
    xserver = {
      enable = true;
    };
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };
    udisks2.enable = true;
  };

  programs = {
    nix-ld.enable = true;
    hyprland.enable = true;
    fish.enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [pkgs.xdg-desktop-portal-gtk];
  };

  users.users.ferps = {
    isNormalUser = true;
    uid = 1000;
    description = "Ferps";
    extraGroups = ["networkmanager" "wheel" "video" "docker"];
    shell = pkgs.fish;
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  nixpkgs.overlays = [
    inputs.neovim-nightly-overlay.overlays.default
  ];

  virtualisation.docker = {
    enable = true;
    daemon.settings = {
      "data-root" = "/home/docker-data";
    };
    rootless = {
      enable = true;
      setSocketVariable = true;
    };
  };

  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };

  programs.direnv.enable = true;

  zramSwap.enable = true;
  zramSwap.algorithm = "zstd";
  zramSwap.memoryPercent = 50; # Ele usará até 50% da sua RAM para criar o dispositivo comprimido

  environment = {
    systemPackages = with pkgs; [
      # Ferramentas Base
      vim
      git
      gh
      home-manager
      stow
      firefox
      kitty
      blueman
      networkmanagerapplet
      pavucontrol
      neovim
      dunst
      waybar
      google-chrome
      kdePackages.dolphin
      kdePackages.ark
      kdePackages.qtsvg
      kdePackages.kio-fuse
      wl-clipboard
      cliphist
      rofi
      wlogout
      hyprpaper
      hyprlock
      hyprshot
      libreoffice
      ffmpeg
      docker
      psmisc
      spotify
      fastfetch
      discord
      hypridle
      hyprpolkitagent
      playerctl
      brightnessctl
      bibata-cursors
      btop
      direnv
      jq
      libnotify
      zip
      unzip
      (lua5_4.withPackages (ps:
        with ps; [
          luasocket
          luafilesystem
        ]))
      luaPackages.luafilesystem
      vlc

      # Ferramentas de Dev
      zig
      nodejs
      bun
      openssl
      prisma-engines
      lombok
      claude-code
      gcc
      tree-sitter
      maven
      prettier
      insomnia
      go
      postgresql
      jetbrains.datagrip
      gnumake
      zlib
      glib
      gtk3
      libx11
      libxext
      libxrender
      libxtst
      libxi
      nss
      nspr
      cups
      alsa-lib
      expat
      libdrm
      mesa
      libGL
      railway

      # LSPs, Formatadores e Dependências do Neovim
      alejandra
      nil
      google-java-format
      lua-language-server
      typescript-language-server
      svelte-language-server
      prisma-language-server
      zls
      biome
      lemminx
      jdt-language-server
      ripgrep
      fd
      lldb
      angular-language-server
      hyprls
      fzf
      bat
      obs-studio
      blender
      (python3.withPackages (python-pkgs:
        with python-pkgs; [
          requests
        ]))
    ];

    sessionVariables = {
      NIXOS_OZONE_WL = "1";
      MOZ_ENABLE_WAYLAND = "1";

      JAVA_8_HOME = "${pkgs.jdk8}/lib/openjdk";
      JAVA_11_HOME = "${pkgs.jdk11}/lib/openjdk";
      JAVA_17_HOME = "${pkgs.jdk17}/lib/openjdk";
      JAVA_21_HOME = "${pkgs.jdk21}/lib/openjdk";
      JAVA_25_HOME = "${pkgs.jdk25}/lib/openjdk";
      LOMBOK_JAR = "${pkgs.lombok}/share/java/lombok.jar";

      PRISMA_SCHEMA_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/schema-engine";
      PRISMA_QUERY_ENGINE_BINARY = "${pkgs.prisma-engines}/bin/query-engine";
      PRISMA_QUERY_ENGINE_LIBRARY = "${pkgs.prisma-engines}/lib/libquery_engine.node";
      PRISMA_FMT_BINARY = "${pkgs.prisma-engines}/bin/prisma-fmt";
    };

    pathsToLink = ["/share/hypr"];
  };
  security.rtkit.enable = true;
  nixpkgs.config.allowUnfree = true;
}
