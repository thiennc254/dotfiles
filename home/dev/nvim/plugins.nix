_: {
  programs.nvf.settings.vim = {
    # Theme
    theme = {
      enable = true;
      name = "tokyonight";
      style = "night";
    };

    # Syntax highlighting và parser
    treesitter.enable = true;

    # Completion
    autocomplete.blink-cmp.enable = true;

    # Tìm kiếm file và nội dung
    telescope.enable = true;

    # Statusline
    statusline.lualine.enable = true;

    # Hiển thị phím tắt
    binds.whichKey.enable = true;

    # File explorer
    filetree.neo-tree.enable = true;

    # Git integration
    git.enable = true;
    git.gitsigns.enable = true;
  };
}
