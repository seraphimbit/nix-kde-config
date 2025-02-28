{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history.size = 10000;
    shellAliases = {
      nixcargo = "nix-shell --command zsh -p cargo";
      nixgo = "nix-shell --command zsh -p go_1_22";
      nixnode = "nix-shell --command zsh -p nodejs_23";
      nixpy = "nix-shell --command zsh -p python3";
    };
  };

  programs.zsh.initExtra = "source ~/.p10k.zsh";
  programs.zsh.plugins = [
    {
      name = "powerlevel10k";
      src = pkgs.zsh-powerlevel10k;
      file = "share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
    }
  ];
}
