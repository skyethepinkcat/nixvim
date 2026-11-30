{
  pkgs,
  lib,
  ...
}:
{
  extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin rec {
      name = "kerboscript";
      src = pkgs.fetchFromGitHub {
        owner = "KSP-KOS";
        repo = "EditorTools";
        rev = "a436248";
        hash = "sha256-bzXORgvb7ujh6OnYauZRf1n6PpozijGjuBs86mzI3zw=";
      };
      sourceRoot = "${src.name}/VIM/vim-kerboscript";
    })
  ];
}
