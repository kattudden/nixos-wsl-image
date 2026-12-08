{settings, ...}: {
  imports = [
    ./files
    ./programs
    ./services
  ];

  home = {
    username = settings.user.name;
    homeDirectory = settings.user.homeDirectory;
    stateVersion = settings.homeStateVersion;
  };

  programs.home-manager.enable = true;
}
