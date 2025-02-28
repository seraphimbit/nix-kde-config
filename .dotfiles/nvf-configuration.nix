{
  pkgs,
  lib,
  ...
}: {
  vim = {
    theme = {
      enable = true;
      name = "dracula";
      style = "dark";
    };

    visuals.nvim-web-devicons.enable = true;
    statusline.lualine.enable = true;
    telescope.enable = true;

    autocomplete.nvim-cmp.enable = true;

    filetree.neo-tree.enable = true;
    filetree.nvimTree.enable = true;

    mini.fuzzy.enable = true;
    mini.notify.enable = true;

    binds.cheatsheet.enable = true;
    binds.whichKey.enable = true;
    binds.whichKey.setupOpts.notify = true;

    languages = {
      enableLSP = true;
      enableTreesitter = true;
      enableDAP = true;
      enableFormat = true;
      enableExtraDiagnostics = true;

      nix = {
        enable = true;
        lsp.enable = true;
        treesitter.enable = true;
      };
      ts = {
        enable = true;
        lsp.enable = true;
        treesitter.enable = true;
      };
      rust = {
        enable = true;
        lsp.enable = true;
        lsp.package = pkgs.rust-analyzer;
        treesitter.enable = true;
        crates = {
          enable = true;
          codeActions = true;
        };
        dap.enable = true;
      };
      lua = {
        enable = true;
        lsp.enable = true;
        treesitter.enable = true;
      };
      go = {
        enable = true;
        lsp.enable = true;
        treesitter.enable = true;
      };
      python = {
        enable = true;
        lsp.enable = true;
        treesitter.enable = true;
      };
    };
  };
}
