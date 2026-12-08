{pkgs, ...}: {
  programs.tmux = {
    enable = true;
    shortcut = "a";
    secureSocket = false;
    terminal = "screen-256color";
    plugins = with pkgs; [
      tmuxPlugins.better-mouse-mode
      tmuxPlugins.nord
    ];
    newSession = true;
    clock24 = true;
    mouse = true;
  };
}
