{pkgs, settings, ...}: {
  programs.git = {
    enable = true;
    package = pkgs.gitFull;
    settings = {
      user = {
        name = settings.user.fullName;
        email = settings.user.email;
      };
      color = {
        ui = "auto";
      };
      pull = {
        rebase = true;
      };
      credential = {
        helper = "${pkgs.gitFull}/bin/git-credential-libsecret";
      };
      init = {
        defaultBranch = "main";
      };
      alias = {
        co = "checkout";
        pl = "pull";
        pu = "push";
      };
    };
    signing = {
      key = settings.git.signing.key;
      signByDefault = settings.git.signing.enable;
    };
  };
  programs.gitui.enable = true;
}
