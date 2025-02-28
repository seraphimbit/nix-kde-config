{
  config,
  pkgs,
  ...
}: {
  programs.vscode = {
    enable = true;
    #package = pkgs.vscode; #this tells nix to use the vscode from the pkgs
    extensions = with pkgs.vscode-extensions; [
      dracula-theme.theme-dracula
      ms-python.python
      rust-lang.rust-analyzer
      pkief.material-icon-theme
      bbenoist.nix
      golang.go
      ms-azuretools.vscode-docker
    ];
    userSettings = {
      "workbench.iconTheme" = "material-icon-theme";
      "workbench.colorTheme" = "Dracula Theme Soft";
      "rust-analyzer.cargo.features" = "all"; # Enable all Cargo features
      "rust-analyzer.lens.enable" = true; # Enable code lens
      "docker.host" = "unix:///var/run/docker.sock"; # Default Docker socket
    };
  };
}
