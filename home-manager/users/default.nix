{settings, ...}: {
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
  };

  programs.home-manager.enable = true;
}
