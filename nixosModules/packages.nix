{ pkgs, lib, config, ... }:

    /*
     * File Path: ./nixosModules/packages.nix --- File Type: Module
     * ------------------------------------------------------------
     * This module declares the packages for the system to install.
     */

{
  imports =
  [
  /* <nixpkgs/nixos/modules/programs/plasma-manager.nix> */
  ./packages/overrides.nix
  ./packages/defaults.nix
  ./packages/entries.nix
  ];

  /* List packages installed in system profile. To search, run ' nix search wget ' */

  environment.systemPackages = with pkgs;
  [
    xppen_3
    pkgs.home-manager
    #letmepush3
    # Basic Utilities
    linuxKernel.packages.linux_zen.virtualboxGuestAdditions
    framework-tool
    wineWowPackages.waylandFull
    kdePackages.plasma-integration
    rocmPackages.rocminfo
    nvtopPackages.amd
    starship
    rustup
    clinfo
    btop
    hyfetch
    vim
    wget
    git
    visualvm
    jprofiler
    unrar
    #
    libdecor
    dotnet-sdk_10
    libreoffice-collabora
    collabora-online
    libreoffice-qt
    hunspell
    hunspellDicts.en_US
    hunspellDicts.de_DE
    hyphenDicts.en_US
    hyphenDicts.de_DE
  ];

  users.users.madeline.packages = with pkgs;
  [
    /* General Purpose */
    kdePackages.kate
    floorp-bin
    tor-browser
    vesktop
    discord
    legcord
    obsidian
    gparted
    thunderbird-esr
    simplex-chat-desktop
    # pidgin
    mumble
    mumble_overlay
    #
    /* Privacy */
    #
    /* Security */
    #
    /* Misc */
    lmstudio
    wireshark
    #
    /* Programming/Development */
    # jetbrains.rider
    # jetbrains.rust-rover
    # jetbrains.ruby-mine
    # jetbrains.pycharm
    # jetbrains.webstorm
    # jetbrains.phpstorm
    # jetbrains.mps
    jetbrains.idea
    # jetbrains.clion
    # jetbrains.goland
    # jetbrains.dataspell
    # jetbrains.datagrip
    # jetbrains.gateway
    vscodium
    #
    #winboat
    #
    /* Content Creation */
    bitwig-studio
    davinci-resolve
    manuskript
    krita
    #
    gpu-screen-recorder-gtk
    #affinity studio
    blender
    blockbench
    godot
    godot-mono
    godotPackages_4_6.godot-mono
    slade
    # obs
    #
    /* Content */
	# music app here
    koodo-reader
    sigil
    pageedit
    steam
    adwsteamgtk
    r2modman
    protonup-qt
    prismlauncher
    modrinth-app
    worldpainter
    xonotic
    vintagestory
    supertux
    supertuxkart
    vmware-workstation
    virtualbox
	virtualboxKvm
    ryubing
    eden
    cemu
    snes9x
    #bottles
    #lutris
    # thunderbird
    # firefox
    syncthing
    ghidra
    handbrake
    kdePackages.kdenlive
    cine
    mpv
    haruna
    celluloid
    vlc
    # (callPackage ./packages/vanilla/default.nix { })
    android-tools
    usbutils
    localsend
  ];

  programs =
  {
    xppen.enable = true;
    appimage =
    {
    enable = true;
    binfmt = true;
    };
    steam =
    {
      enable = true;
      remotePlay.openFirewall = true;
      dedicatedServer.openFirewall = true;
      localNetworkGameTransfers.openFirewall = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ]; # doesnt work
    };
    wireshark.enable = true;
    java =
    {
      enable  = true;
      package = pkgs.openjdk21;
    };
    /*nix-ld =
    {
      enable = true;
      libraries = with pkgs;
      [
        gtk3
        glib
        libGL
        xorg.libX11
        xorg.libXtst
        xorg.libXxf86vm
        xorg.libXext
        libglvnd
      ];
    };*/
  };
}
