{ symlinkJoin, vimPlugins }:

#
# https://github.com/breuerfelix/feovim/blob/main/syntax.nix
#

let
  grammarsPath = symlinkJoin {
    name = "nvim-treesitter-grammars";
    paths = vimPlugins.nvim-treesitter.withAllGrammars.dependencies;
  };
in
''
  -- also make sure to append treesitter since it bundles some languages
  vim.opt.runtimepath:append("${vimPlugins.nvim-treesitter}")
  -- append all *.so files
  vim.opt.runtimepath:append("${grammarsPath}")
''
