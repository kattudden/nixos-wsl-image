{pkgs, ...}: {
  programs = {
    gnupg.agent = {
      enable = true;
      settings = {
        default-cache-ttl = 14400;
      };
      pinentryPackage = pkgs.pinentry-tty;
    };
  };
}
