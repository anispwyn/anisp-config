{
  inputs,
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    globals = {
      maplocalleader = ",";
      mapleader = " ";
    };

    diagnostic = {
      settings = {
        virtual_text = true;
      };
    };

    opts = {
      scrolloff = 10;
      tabclose = "uselast";
      backspace = "indent,eol,start,nostop";
      breakindent = true;
      cmdheight = 0;
      confirm = true;
      cursorline = true;
      diffopt = "internal,filler,closeoff,algorithm:histogram,linematch:60";
      expandtab = true;
      fillchars = "eob: ";
      ignorecase = true;
      infercase = true;
      laststatus = 3;
      linebreak = true;
      mouse = "a";
      number = true;
      relativenumber = true;
      shiftround = true;
      shiftwidth = 2;
      showmode = false;
      showtabline = 1;
      signcolumn = "yes";
      smartcase = true;
      splitbelow = true;
      splitright = true;
      tabstop = 2;
      termguicolors = true;
      timeoutlen = 500;
      title = true;
      updatetime = 300;
      clipboard = "unnamedplus";
      virtualedit = "block";
      wrap = false;
      writebackup = false;
      shortmess = "FsIcC";
      undofile = true;
      backup = false;
      swapfile = false;
    };
  };
}
