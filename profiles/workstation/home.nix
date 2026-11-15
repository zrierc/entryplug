{ pkgs, ... }:

{
  imports = [
    ../agents/home.nix
    ../../modules/home/ghostty.nix
    ../../modules/home/karabiner.nix
    ../../modules/home/aerospace.nix
    ../../modules/home/steam-presence.nix
  ];

  # needs a video player, so workstation not agents
  home.packages = with pkgs; [
    ani-cli
    bun
    nodejs_26
    rustc
    cargo
    nixfmt
    statix
  ];
}
