{ pkgs, constants, ... }:

{
  imports = [
    ./dotfiles.nix
    ./packages.nix
    ./fonts.nix
    ./harness.nix

    # Apps
    ./apps/ansible.nix
    ./apps/foot.nix
    ./apps/bitwarden.nix
    ./apps/direnv.nix
    ./apps/noctalia.nix
    ./apps/obs.nix
    ./apps/obsidian.nix
    ./apps/shell.nix
    ./apps/starship.nix
    ./apps/syncthing.nix
    ./apps/zed.nix
    ./apps/zoxide.nix
  ];

  home.username = "${constants.username}";
  home.homeDirectory = "/home/${constants.username}";

  home.pointerCursor = {
    enable = true;
    name = "Adwaita";

    package = pkgs.adwaita-icon-theme;
  };

  home.stateVersion = "25.05";
}
