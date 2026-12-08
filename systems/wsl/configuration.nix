{settings, ...}: {
  networking.hostName = settings.hostName;

  system.stateVersion = settings.stateVersion;
}
