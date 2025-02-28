{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.git = {
    enable = true;
    userName = "seraphimbit";
    userEmail = "pandoraise@gmail.com";
    extraConfig = {
      init.defaultBranch = "main";
    };
  };
}
