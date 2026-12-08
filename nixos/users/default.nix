{
  pkgs,
  settings,
  ...
}: {
  users.users.${settings.user.name} = {
    isNormalUser = true;
    description = settings.user.fullName;
    extraGroups = settings.user.extraGroups;
    shell = pkgs.${settings.user.shell};
  };

  security.sudo.wheelNeedsPassword = false;
}
