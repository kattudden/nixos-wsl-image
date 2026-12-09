{
  config,
  settings,
  ...
}: {
  imports = [
    ./files
    ./programs
    ./repositories
    ./services
  ];

  home = {
    username = settings.user.name;
    homeDirectory = settings.user.homeDirectory;
    stateVersion = settings.homeStateVersion;
    sessionVariables = {
      EDITOR = "vim";
    };
  };

  xdg.userDirs = {
    enable = true;
    createDirectories = true;
    setSessionVariables = true;
    extraConfig = {
      CODE = "${config.home.homeDirectory}/Code";
      WORK = "${config.home.homeDirectory}/Work";
    };
  };

  programs.home-manager.enable = true;
}
