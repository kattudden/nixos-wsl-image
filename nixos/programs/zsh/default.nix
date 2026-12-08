{settings, ...}: {
  programs.zsh.enable = settings.user.shell == "zsh";
}
