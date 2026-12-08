{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    curl
    fd
    git
    htop
    jq
    neovim
    ripgrep
    unzip
    vim
    wget
  ];
}
