{ symlinkJoin, vimPlugins }:

symlinkJoin {
  name = "nvim-treesitter-grammars";
  paths = vimPlugins.nvim-treesitter.withAllGrammars.dependencies;
}
