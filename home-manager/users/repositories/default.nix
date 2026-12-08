{
  lib,
  pkgs,
  settings,
  ...
}: let
  repo = settings.flakeRepository;
  repoParent = dirOf repo.path;
in {
  home.activation.cloneFlakeRepository = lib.mkIf repo.enable (lib.hm.dag.entryAfter ["writeBoundary"] ''
    repo_path="${repo.path}"
    repo_parent="${repoParent}"

    if [ -d "$repo_path/.git" ]; then
      echo "Flake repository already exists at $repo_path"
    elif [ -e "$repo_path" ]; then
      echo "Skipping flake repository clone: $repo_path already exists but is not a Git repository" >&2
    else
      mkdir -p "$repo_parent"
      if ! ${pkgs.git}/bin/git clone "${repo.url}" "$repo_path"; then
        echo "Warning: failed to clone flake repository from ${repo.url}" >&2
      fi
    fi
  '');
}
