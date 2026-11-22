_: {
  programs.nvf.settings.vim = {
    lineNumberMode = "relNumber";

    options = {
      autoindent = true;
      mouse = "a";
      shiftwidth = 2;
      signcolumn = "yes";
      splitbelow = true;
      splitright = true;
      tabstop = 2;
      updatetime = 250;
      wrap = false;
    };

    luaConfigRC.basicOptions = ''
      vim.opt.expandtab = true
      vim.opt.ignorecase = true
      vim.opt.smartcase = true
    '';

    keymaps = [
      {
        key = "jk";
        mode = "i";
        action = "<ESC>";
        silent = true;
        desc = "ESC";
      }

      {
        key = "<leader>w";
        mode = "n";
        action = "<cmd>write<CR>";
        silent = true;
        desc = "Save file";
      }

      {
        key = "<leader>q";
        mode = "n";
        action = "<cmd>quit<CR>";
        silent = true;
        desc = "Quit window";
      }
    ];
  };
}
