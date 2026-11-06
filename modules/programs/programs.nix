{
  pkgs,
  config,
  system,
  inputs,
  ...
}:
{

  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.packageOverrides = pkgs: {
    unstable = import <nixos-unstable> { config = config.nixpkgs.config; };
  };
  services.flatpak.enable = true;
  programs.nix-ld.enable = true;
  environment.systemPackages = with pkgs; [

    # Sem Categoria
    firefox
    wine
    wayvnc
    gnupg
    winetricks
    #inav-configurator

    inputs.zen-browser.packages."${system}".twilight
    signal-desktop
    discord

    # Terminal
    fastfetch
    btop
    powertop
    lm_sensors
    #cowsay
    #fortune
    #cbonsai
    #cmatrix
    #asciiquarium
    wget

    # Arquivos
    nautilus
    yazi
    gvfs
    glib
    udiskie
    gnome-disk-utility
    rar
    unrar
    zip
    unzip
    gnutar
    xz
    gzip
    gpa

    # Produtividade
    obsidian
    anki-bin
    #libreoffice

    # Dev
    arduino
    nasm
    openssl
    pkg-config
    docker
    jdk
    jdk8
    openjdk8
    jdk11
    jdk21
    openjfx21
    #openjfx11
    #openjfx8
    webkitgtk_6_0
    git
    probe-rs-tools
    rustup
    rustc
    cargo
    gcc
    scrcpy
    python3
    python3Packages.matplotlib
    android-tools
    android-studio

    # 3D & 2D
    godot-mono
    dotnetCorePackages.sdk_8_0
    blender
    freecad-wayland
    #librecad
    #cura-appimage
    orca-slicer
    inkscape
    #blender
    kicad

    # Video e audio
    easyeffects
    obs-studio
    vlc
    mpv
    pavucontrol
    davinci-resolve

    # Jogos
    prismlauncher
    r2modman

  ];
}
