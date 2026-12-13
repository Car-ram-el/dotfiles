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
      settings = {
        keymap = {
          preset = "enter";
          "<Tab>" = [ "select_next" "snippet_forward" "fallback" ];
          "<S-Tab>" = [ "select_prev" "snippet_backward" "fallback" ];
        };
        # nothing preselected, so Enter only accepts after you Tab onto an item
        completion.list.selection.preselect = false;
      };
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
        "<leader>gb" = { action = "git_branches"; options.desc = "Git branches (enter = checkout)"; };
        "<leader>gc" = { action = "git_commits"; options.desc = "Git commits"; };
        "<leader>gC" = { action = "git_bcommits"; options.desc = "Git commits (this file)"; };
        "<leader>gs" = { action = "git_status"; options.desc = "Git status"; };
      };
    };

    # git
    plugins.gitsigns.enable = true;
    plugins.diffview.enable = true;
    plugins.lazygit.enable = true;
    # lazygit navigates with k/j; the global t-mode kj->Esc would kick it to normal mode
    autoCmd = [{
      event = "FileType";
      pattern = "lazygit";
      callback.__raw = "function() vim.keymap.set('t', 'k', 'k', { buffer = true, nowait = true }) end";
    }];
    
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
      { mode = "n"; key = "<leader>gg"; action = "<cmd>LazyGit<cr>"; options.desc = "LazyGit"; }
      { mode = "n"; key = "<leader>gd"; action = "<cmd>DiffviewOpen<cr>"; options.desc = "Diff working tree"; }
      { mode = "n"; key = "<leader>gD"; action = ":DiffviewOpen origin/staging...HEAD"; options.desc = "Diff vs ref (edit ref)"; }
      { mode = "n"; key = "<leader>gh"; action = "<cmd>DiffviewFileHistory %<cr>"; options.desc = "File history"; }
      { mode = "n"; key = "<leader>gq"; action = "<cmd>DiffviewClose<cr>"; options.desc = "Close diff"; }
      { mode = "n"; key = "]h"; action = "<cmd>Gitsigns next_hunk<cr>"; options.desc = "Next hunk"; }
      { mode = "n"; key = "[h"; action = "<cmd>Gitsigns prev_hunk<cr>"; options.desc = "Prev hunk"; }
      { mode = "n"; key = "<leader>gp"; action = "<cmd>Gitsigns preview_hunk<cr>"; options.desc = "Preview hunk"; }
      { mode = "n"; key = "<leader>ga"; action = "<cmd>Gitsigns stage_hunk<cr>"; options.desc = "Stage hunk"; }
      { mode = "n"; key = "<leader>gr"; action = "<cmd>Gitsigns reset_hunk<cr>"; options.desc = "Reset hunk"; }
      { mode = "n"; key = "<leader>gl"; action = "<cmd>Gitsigns blame_line<cr>"; options.desc = "Blame line"; }
    ];
  };
}
