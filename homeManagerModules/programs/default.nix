{pkgs, ...}: {
  imports = [
    ./editor
    ./media
    ./messaging
    ./shell
    ./wezterm
    ./firefox.nix
    ./hyprland.nix
    ./umu.nix
  ];
  programs = {
    gpg.enable = true;
    thunderbird.enable = true;
  };
  home.packages = builtins.attrValues {
    inherit (pkgs) bitwarden-desktop wine-wayland nixpkgs-review seahorse;
  };
}
