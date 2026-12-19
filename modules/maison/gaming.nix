{ pkgs, ... }:

{
  programs.steam = {
    enable = true;
    extraPackages = with pkgs; [
      mangohud
      gamemode
    ];
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };

  programs.gamemode.enable = true;

  boot.kernel.sysctl."kernel.split_lock_mitigate" = 0;

  environment.systemPackages = with pkgs; [
    steam-run
    heroic-unwrapped
    lutris

    freetype
    fontconfig
    libxrender
    libxext

    wineWow64Packages.waylandFull
    winetricks

    vulkan-tools
    pkgsi686Linux.vulkan-tools
  ];

  programs.nix-ld.libraries = with pkgs; [
    gamemode
    libGL
    vulkan-loader
    libx11
  ];
}
