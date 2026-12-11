{
  pkgs,
  lib,
  self,
  config,
  ...
}: {
  imports = [
    ./bash.nix
    ./btop.nix
    ./carapace.nix
    ./git.nix
    ./nushell.nix
    ./shellAliases.nix
    ./starship.nix
    ./zellij.nix
    ./zoxide.nix
    ./zsh.nix
  ];
  home.packages =
    [
      pkgs.comma
      #pkgs.gomuks # TODO: replace gomuks with a new client.
      pkgs.killall
      pkgs.sops
    ]
    ++ lib.optional (config.host == "uriel") self.packages.${pkgs.stdenv.system}.snix-cli;
  programs = {
    nh.enable = true;
    direnv.enable = true;
    tealdeer.enable = true;
    bat.enable = true;
    nix-index = {
      enable = true;
      enableBashIntegration = false;
      enableFishIntegration = false;
      enableZshIntegration = false;
      enableNushellIntegration = false;
    };
    ripgrep.enable = true;
    moor.enable = true;
  };
}
