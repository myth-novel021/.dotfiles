{ pkgs, lib, ... }:
{
    programs.nixvim = {
      enable = true;
      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
        "barbar.nvim"
      ]; 
      nixpkgs.useGlobalPackages = true;
      version.enableNixpkgsReleaseCheck = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;

      clipboard.providers.xclip.enable = true;

      colorschemes.catppuccin = {
        enable = true;
        settings.flavour = "macchiato";
      };

      autoCmd = [
        {
          event = "FileType";
          pattern = "nix";
          command = "setlocal tabstop=2 shiftwidth=2";
        }
      ];

      keymaps = [
        {
          key = "<C-o>";
          action = ":Oil --float<CR>";
          mode = ["n"];
        }
        {
          key = "<C-d>";
          action = ":Obsidian template TODO<CR>";
          mode = ["n"];
        }
        {
          key = "<C-s>";
          action = ":Obsidian template schedule<CR>";
          mode = ["n"];
        }
        {
          key = "<C-c>";
          action = ":Obsidian template scrap<CR>";
          mode = ["n"];
        }
        {
          key = "<C-n>";
          action = ":Obsidian template knowledge<CR>";
          mode = ["n"];
        }
        {
          key = "<C-a>";
          action = ":Obsidian template archive<CR>";
          mode = ["n"];
        }
        {
          key = "<C-p>";
          action = ":Obsidian template link<CR>";
          mode = ["n"];
        }
        {
          key = "<C-y>";
          action = ":Obsidian today<CR>";
          mode = ["n"];
        }
        {
          key = "<C-f>";
          action = ":Telescope live_grep<CR>";
          mode = ["n"];
        }
        {
          key = "<C-g>";
          action = ":Telescope find_files<CR>";
          mode = ["n"];
        }
        {
          key = "<C-j>";
          action = "<C-w>j";
          mode =["n"];
        }
        {
          key = "<C-k>";
          action = "<C-w>k";
          mode =["n"];
        }
        {
          key = "<C-l>";
          action = "<C-w>l";
          mode =["n"];
        }
        {
          key = "<C-h>";
          action = "<C-w>h";
          mode =["n"];
        }
      ];

      opts = {
        fileencoding = "utf-8";
        encoding = "utf-8";
        hidden = true;
        autoread = true;
        autowriteall = true;
        swapfile = false;
        undofile = false;
        backup = false;
        cursorline = true;
        number = true;
        relativenumber = true;
        ruler = true;
        wrap = false;
        showmatch = true;
        showtabline = 2;
        shiftwidth = 4;
        tabstop = 4;
        expandtab = true;
        autoindent = true;
        smartindent = true;
        termguicolors = true;
        clipboard = "unnamedplus";
        wildmenu = true;
        laststatus = 2;
        showcmd = true;
      };

      plugins = {
        lsp-lines.enable = true;
        trouble = {
          enable = true;
          settings = {
            auto_close = true;
            auto_preview = true;
            auto_refresh = true;
            follow = true;
            indent_guides = true;

          };
        };
        lsp = {
          enable = true;
          servers = {
            nixd.enable = true;
            marksman.enable = true;
            ccls.enable = true;
          };
        };
        cmp = {
          enable = true;
          autoEnableSources = true;
          settings = {
            sources = [
              { name = "nvim_lsp"; }
              { name = "path"; }
              { name = "buffer"; }
            ];
            mapping = {
              "<C-Space>" = "cmp.mapping.complete()";
              "<C-e>" = "cmp.mapping.close()";
              "<CR>" = "cmp.mapping.confirm({ select = true })";
              "<S-Tab>" = "cmp.mapping(cmp.mapping.select_prev_item(), {'i', 's'})";
              "<Tab>" = "cmp.mapping(cmp.mapping.select_next_item(), {'i', 's'})";
            };
          };
        };
        barbar.enable = true;
        lualine.enable = true;
        nvim-autopairs.enable = true;
        auto-save.enable = true;
        oil = {
          enable = true;
          settings = {
            float = {
              preview_split = "auto";
            };
          };
        };
        toggleterm = {
          enable = true;
          settings = {
            size = 100;
            open_mapping = "[[<C-t>]]";
            hide_numbers = true;
            shade_filetypes = {};
            shade_terminals = true;
            shading_factor = 2;
            start_in_insert = true;
            insert_mappings = true;
            persist_size = true;
            direction = "float";
            close_on_exit = true;
          };
        };
        lazygit.enable = true;
        telescope.enable = true;
        treesitter = {
          enable = true;
          ensureInstalled = "all";
          grammarPackages = with pkgs.vimPlugins.nvim-treesitter-parsers; [
            zsh
            yaml
            xml
            vue
            vim
            typst
            typescript
            rst
            python
            php
            nix
            markdown
            lua
            json
            javascript
            java
            html
            csv
            css
            cpp
            c_sharp
            c
            bash
          ];
        };
        dashboard.enable = true;
        dropbar.enable = true;
        hlchunk = {
          enable = true;
          settings = {
            blank = {
              enable = false;
            };
            chunk = {
              chars = {
                horizontal_line = "─";
                left_bottom = "╰";
                left_top = "╭";
                right_arrow = "─";
                vertical_line = "│";
              };
              enable = true;
              exclude_filetypes = {
                lazyterm = true;
                neo-tree = true;
              };
              style = {
                fg = "#91bef0";
              };
              use_treesitter = true;
            };
            indent = {
              chars = [
                "│"
              ];
              exclude_filetypes = {
                lazyterm = true;
                neo-tree = true;
              };
              style = {
                fg = "#45475a";
              };
              use_treesitter = false;
            };
            line_num = {
              style = "#91bef0";
              use_treesitter = true;
            };
          };
        };
        treesitter-context = {
          enable = true;
          settings = {
            enable = true;
            multiwindow = false;
            max_lines = 0;
            min_window_height = 0;
            line_numbers = true;
            multiline_threshold = 20;
            trim_scope = "outer";
            mode = "cursor";
            separator = null;
            zindex = 20;
            on_attach = null;
          };
        };
        glance.enable = true;
        markview.enable = true;
        diffview.enable = true;
        web-devicons.enable = true;
        typst-vim.enable = true;
        typst-preview.enable = true;
        obsidian = {
          enable = true;
          settings = {
            legacy_commands = false;
            frontmatter = {
              enable = false;
              /*
              func.__raw = ''
                function(note)
                  if note.metadata ~= nil and not vim.tbl_isempty(note.metadata) then
                    return note.metadata
                  end

                  local out = { 
                    title = note.title or "", 
                    tags = {} 
                  }

                  if _G._last_obsidian_tags then
                    out.tags = vim.fn.deepcopy(_G._last_obsidian_tags)
                  end

                  return out
                end
              '';
              */
            };
            note_id_func.__raw = ''
              function(title)
                return tostring(os.date("%Y%m%d_%H%M%S"))
              end
            '';
            completion = {
              nvim_cmp = true;
            };
            workspaces = [
              {
                name = "default";
                path = "/home/rei/Documents/Obsidian";
              }
            ];
            templates = {
              folder = "Template";
              date_format = "%Y-%m-%d";
              time_format = "%H:%M";
            };
            daily_notes = {
              folder = "/";
              date_format = "Diary-%Y-%m-%d";
              template = "diary.md";
            };
          };
          /*
          extraConfigLua = ''
            _G._last_obsidian_tags = {}

            vim.api.nvim_create_autocmd({"BufEnter", "BufWritePost"}, {
              pattern = "*.md",
              callback = function()
                local ok, obsidian = pcall(require, "obsidian")
                if not ok then return end

                local client = obsidian.get_client()
                if not client then return end

                -- 現在のバッファのノート情報を取得
                local note = client:get_current_note()
                if note and note.tags then
                  _G._last_obsidian_tags = vim.fn.deepcopy(note.tags)
                end
              end,
            })
          '';
          */
        };
      };
    };
}
