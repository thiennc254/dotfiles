_: {
  imports = [
    ./options.nix
    ./plugins.nix
    ./languages
  ];

  programs.nvf = {
    enable = true;

    settings.vim = {
      viAlias = false;
      vimAlias = true;
    };
  };
}
