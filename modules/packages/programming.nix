{ pkgs, ... }:

{
  my.packageSets.programming = 
  with pkgs; [
      # cli software
      R
      python3
      go
      neovim
      tree-sitter # required for neovim-treesitter
      gcc # required for tree-sitter
      lazygit # git tui helper
      cargo # needed for nil (nix LSP)
  ];
}

