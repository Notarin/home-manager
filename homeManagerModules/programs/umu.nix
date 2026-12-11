{
  pkgs,
  lib,
  config,
  ...
}: {
  options.programs.umu = {
    enable = lib.mkEnableOption "umu-run";
    package = lib.mkPackageOption pkgs "umu-launcher" {};
    addDesktopEntry = lib.mkEnableOption "the umu-run desktop entry";
  };

  config = {
    programs.umu = {
      enable = lib.mkIf (config.host == "uriel") true;
      addDesktopEntry = config.programs.umu.enable;
    };

    home.packages = lib.mkIf config.programs.umu.enable [config.programs.umu.package];

    xdg.desktopEntries.umu-run = lib.mkIf config.programs.umu.addDesktopEntry {
      name = "umu-run";
      genericName = "Windows Program Launcher";
      comment = "Run Windows executables and batch files with umu-run";
      exec = "${lib.getExe config.programs.umu.package} %f";
      mimeType = [
        "application/x-ms-dos-executable"
        "application/x-msdownload"
        "application/vnd.microsoft.portable-executable"
        "application/x-bat"
      ];
      terminal = false;
      type = "Application";
      categories = ["Utility" "Emulator"];
    };
  };
}
