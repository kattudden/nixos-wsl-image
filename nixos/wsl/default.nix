{settings, ...}: {
  wsl = {
    enable = true;
    defaultUser = settings.wsl.defaultUser;

    wslConf = {
      automount.root = settings.wsl.automountRoot;
      network.generateHosts = settings.wsl.generateHosts;
      network.generateResolvConf = settings.wsl.generateResolvConf;
    };
  };
}
