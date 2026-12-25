{ pkgs, inputs, ... }:
let
  inherit (pkgs.stdenv.hostPlatform) system;
in
{
  home.sessionVariables.VISUAL = "nvim";

  programs.neovim = {
    package = inputs.neovim-nightly.packages.${system}.default;
    defaultEditor = true;
    viAlias = true;
    # withNodeJs = true;
    withPython3 = false;
    withRuby = false;
    sideloadInitLua = true;

    extraPackages = builtins.attrValues {
      inherit (pkgs)
        ripgrep
        fzf
        fd
        xclip
        gitMinimal
        tree-sitter
        ;
    };

    plugins = [ pkgs.vimPlugins.nvim-treesitter.withAllGrammars ];
  };
}
