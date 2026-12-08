{
  config,
  pkgs,
  ...
}: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion = {
      enable = true;
    };
    shellAliases = {
      cls = "clear";
      k = "kubectl";
      nix-update-boot = "sudo nixos-rebuild boot --flake ${config.home.homeDirectory}/Code/NixOS#$(hostname)";
      nix-update-build = "sudo nixos-rebuild build --flake ${config.home.homeDirectory}/Code/NixOS#$(hostname)";
      nix-update-switch = "sudo nixos-rebuild switch --flake ${config.home.homeDirectory}/Code/NixOS#$(hostname)";
      tf = "terraform";
      vi = "vim";
    };
    dirHashes = {
      dl = "$HOME/Downloads";
      nconf = "$HOME/Code/NixOS";
    };
    initContent = ''
      setup-envrc() {
        printf '%s\n' '#!/usr/bin/env bash' "" 'eval "$(devenv direnvrc)"' "" 'use devenv' > .envrc && direnv allow
      }
    '';
    plugins = [
      {
        name = "powerlevel10k";
        src = pkgs.zsh-powerlevel10k;
        file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
      }
    ];
    oh-my-zsh = {
      enable = true;
      plugins = [
        "azure"
        "aws"
        "eza"
        "fzf"
        "gcloud"
        "git"
        "golang"
        "history"
        "podman"
        "python"
        "tmux"
      ];
    };
  };
}
