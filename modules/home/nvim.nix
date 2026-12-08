{ flake, config, ... }:

{
  imports = [ flake.inputs.nixvim.homeModules.nixvim ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;

    globals = {
      mapleader = " ";
      maplocalleader = " ";
    };
   
    # indentation
    opts = {
      number = true;
      relativenumber = true;
      foldlevelstart = 99;
      expandtab = true;
      shiftwidth = 2;
      tabstop = 2;
      smartindent = true;
      breakindent = true;
      guicursor = "";
      ignorecase = true;
      smartcase = true;
    };
    plugins.guess-indent.enable = true;

    # completion
    plugins.blink-cmp = {
      enable = true;
      settings.keymap.preset = "super-tab";
    };
    plugins.friendly-snippets.enable = true;
    plugins.nvim-autopairs.enable = true;

    # lsp
    plugins.lspconfig.enable = true;
    lsp.servers = {
      nixd.enable = true;
      lua_ls.enable = true;
      ts_ls.enable = true;
      pyright.enable = true;
      bashls.enable = true;
      hls = { enable = true; package = null; };
      rust_analyzer = { enable = true; package = null; };
    };
    lsp.keymaps = [
      { key = "gd"; lspBufAction = "definition"; }
    ];
    diagnostic.settings = {
      virtual_text = true;
      float = { border = "rounded"; source = true; };
      jump = { float = true; };
    };

    plugins.telescope = {
      enable = true;
      extensions.fzf-native.enable = true;
      settings = {
        defaults = {
          sorting_strategy = "ascending";
          layout_config.prompt_position = "bottom";
          path_display = [ "truncate" ];
        };
        pickers.find_files = {
          hidden = true;
          file_ignore_patterns = [ "^%.git/" ];
        };
      };
      keymaps = {
        "<leader>sf" = { action = "find_files"; options.desc = "Find files"; };
        "<leader>fg" = { action = "live_grep"; options.desc = "Grep in project"; };
        "<leader>fw" = { action = "grep_string"; options.desc = "Grep word under cursor"; };
        "<leader>fb" = { action = "buffers"; options.desc = "Find buffers"; };
        "<leader>fr" = { action = "oldfiles"; options.desc = "Recent files"; };
        "<leader>fh" = { action = "help_tags"; options.desc = "Help tags"; };
        "<leader>fk" = { action = "keymaps"; options.desc = "Keymaps"; };
        "<leader>fd" = { action = "diagnostics"; options.desc = "Diagnostics"; };
        "<leader>f/" = { action = "current_buffer_fuzzy_find"; options.desc = "Search in buffer"; };
        "<leader><leader>" = { action = "resume"; options.desc = "Resume last picker"; };
      };
    };
    
    plugins.treesitter = {
      enable = true;
      highlight.enable = true;
      indent.enable = true;
      folding.enable = true;
      grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
        bash
        c
        diff
        haskell
        html
        javascript
        json
        lua
        luadoc
        markdown
        markdown_inline
        nix
        python
        query
        regex
        rust
        toml
        tsx
        typescript
        vim
        vimdoc
        yaml
      ];
    };
    
    plugins.which-key = {
      enable = true;
      settings.icons.mappings = false;
    };
    
    plugins.nvim-tree = {
      enable = true;
      settings.filesystem_watchers.enable = false;
      settings.renderer = {
        add_trailing = true; # "dir/" = folders w/o icons
        indent_markers.enable = true;
        icons.show = { file = false; folder = false; folder_arrow = false; git = true; };
      };
    };

    clipboard.register="unnamedplus";

    # # insert mode -> abs line no.; other modes -> relativenumber
    # autoGroups = {
    #   numbertoggle = { clear = true; };
    # };

    # autoCmd = [
    #   {
    #     event = [ "BufEnter" "FocusGained" "InsertLeave" "WinEnter" ];
    #     group = "numbertoggle";
    #     pattern = "*";
    #     command = "if &nu && mode() != 'i' | set rnu | endif";
    #   }
    #   {
    #     event = [ "BufLeave" "FocusLost" "InsertEnter" "WinLeave" ];
    #     group = "numbertoggle";
    #     pattern = "*";
    #     command = "if &nu | set nornu | endif";
    #   }
    # ];
    
    # esc alternative
    keymaps = [
      { mode = "i"; key = "kj"; action = "<Esc>"; }
      { mode = "c"; key = "kj"; action = "<C-c>"; }
      { mode = "t"; key = "kj"; action = "<C-\\><C-n>"; }
      { mode = "n"; key = "<leader>e"; action = "<cmd>NvimTreeToggle<cr>"; options.desc = "File tree"; }
      { mode = "n"; key = "<C-h>"; action = "<C-w>h"; options.desc = "Go to left window"; }
      { mode = "n"; key = "<C-l>"; action = "<C-w>l"; options.desc = "Go to right window"; }
    ];
  };
}
