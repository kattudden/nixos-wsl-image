{pkgs, ...}: {
  programs = {
    ranger = {
      enable = true;
      rifle = [
        {
          condition = "ext pdf";
          command = "${pkgs.zathura}/bin/zathura -- \"$@\"";
        }
        {
          condition = "ext mp3|mp4|mkv|ogg|wav|mov|webm";
          command = "${pkgs.mpv}/bin/mpv -- \"$@\"";
        }
        {
          condition = "ext jpeg|jpg|png";
          command = "${pkgs.imv}/bin/imv -- \"$@\"";
        }
      ];
      settings = {
        confirm_on_delete = "never";
      };
    };
  };
}
