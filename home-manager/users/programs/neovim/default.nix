{
  lib,
  pkgs,
  ...
}: {
  programs = {
    nvf = {
      enable = true;
      settings = {
        vim = {
          viAlias = true;
          vimAlias = true;
          lineNumberMode = "number";
          extraPackages = [pkgs.gcc pkgs.gnumake pkgs.pkg-config];
          options = {
            autoindent = true;
            shiftwidth = 2;
            tabstop = 2;
            foldlevelstart = 99;
            foldlevel = 99;
          };
          bell = "none";
          theme = {
            name = lib.mkForce "catppuccin";
            style = "frappe";
          };
          dashboard = {
            startify = {
              enable = true;
              changeToVCRoot = true;
              customFooter = ["Ab ad Fresi!"];
              filesNumber = 10;
              bookmarks = [
                {n = "~/Code/Nixos/";}
              ];
            };
          };
          binds = {
            whichKey = {
              enable = true;
            };
            cheatsheet = {
              enable = true;
            };
          };
          keymaps = [
            {
              key = "<leader>ee";
              desc = "Toggle Neotree";
              mode = "n";
              silent = true;
              action = ":Neotree toggle<CR>";
            }
            {
              key = "<leader>C";
              desc = "Close Window";
              mode = "n";
              silent = true;
              action = ":close<CR>";
            }
            {
              key = "<leader>wq";
              desc = "Write Quit Neovim";
              mode = "n";
              silent = true;
              action = ":wq<CR>";
            }
            {
              key = "<leader>qq";
              desc = "Quit Neovim";
              mode = "n";
              silent = true;
              action = ":q<CR>";
            }
            {
              key = "<leader>qQ";
              desc = "Force-Quit Neovim";
              mode = "n";
              silent = true;
              action = ":q!<CR>";
            }
            {
              key = "<leader>tN";
              desc = "New Tab";
              mode = "n";
              silent = true;
              action = ":tabnew<CR>";
            }
            {
              key = "<leader>tn";
              desc = "Next Tab";
              mode = "n";
              silent = true;
              action = ":tabnext<CR>";
            }
            {
              key = "<leader>tp";
              desc = "Previous Tab";
              mode = "n";
              silent = true;
              action = ":tabprevious<CR>";
            }
            {
              key = "<leader>tc";
              desc = "Close Tab";
              mode = "n";
              silent = true;
              action = ":tabclose<CR>";
            }
            {
              key = "<leader>slr";
              desc = "Split Left | Rigth";
              mode = "n";
              silent = true;
              action = ":vsplit<CR>";
            }
            {
              key = "<leader>snlr";
              desc = "Split New Left | Rigth";
              mode = "n";
              silent = true;
              action = ":vnew<CR>";
            }
            {
              key = "<leader>sud";
              desc = "Split Up / Down";
              mode = "n";
              silent = true;
              action = ":split<CR>";
            }
            {
              key = "<leader>snud";
              desc = "Split New Up / Down";
              mode = "n";
              silent = true;
              action = ":new<CR>";
            }
            {
              mode = "n";
              key = "<leader>ac";
              desc = "AI: CodeCompanion Chat";
              silent = true;
              action = ":CodeCompanionChat<CR>";
            }
            {
              mode = "n";
              key = "<leader>aa";
              desc = "AI: CodeCompanion Inline Prompt";
              silent = true;
              action = ":CodeCompanion<CR>";
            }
            {
              mode = "n";
              key = "<leader>aA";
              desc = "AI: CodeCompanion Actions Menu";
              silent = true;
              action = ":CodeCompanionActions<CR>";
            }
            {
              mode = "n";
              key = "<leader>agc";
              desc = "AI: Git Auto Commit";
              silent = true;
              action = ":!git-ai-commiter<CR>";
            }
          ];
          clipboard = {
            enable = true;
            providers = {
              wl-copy.enable = true;
            };
          };
          ui = {
            borders.enable = true;
            noice.enable = true;
          };
          visuals = {
            nvim-cursorline.enable = true;
            indent-blankline.enable = true;
            nvim-scrollbar.enable = true;
            nvim-web-devicons = {
              enable = true;
            };
          };
          statusline = {
            lualine = {
              enable = true;
              setupOpts.options.theme = lib.mkForce "catppuccin";
              integrations = {
                breadcrumbs = {
                  nvim-navic.enable = true;
                  navbuddy.enable = true;
                };
              };
            };
          };
          notify = {
            nvim-notify.enable = true;
          };
          autocomplete = {
            blink-cmp.enable = true;
          };
          navigation = {
            harpoon = {
              enable = true;
              mappings = {
                listMarks = "<leader>hh";
                markFile = "<leader>ha";
              };
            };
          };
          notes = {
            todo-comments = {
              enable = true;
            };
          };
          telescope = {
            enable = true;
          };
          treesitter = {
            enable = true;
            context.enable = true;
            grammars = with pkgs.vimPlugins.nvim-treesitter.grammarPlugins; [
              yaml
            ];
            highlight.enable = true;
            fold = true;
            indent = {
              enable = true;
            };
          };
          filetree = {
            neo-tree = {
              enable = true;
            };
          };
          git = {
            enable = true;
            gitsigns.enable = true;
            gitsigns.codeActions.enable = false;
          };
          lsp = {
            enable = true;
            formatOnSave = true;
            trouble = {
              enable = true;
            };
            inlayHints.enable = true;
            nvim-docs-view.enable = true;
            otter-nvim.enable = true;
          };
          debugger = {
            nvim-dap = {
              enable = true;
              ui.enable = true;
            };
          };
          comments = {
            comment-nvim = {
              enable = true;
            };
          };
          spellcheck = {
            enable = true;
            languages = ["de" "en"];
            programmingWordlist.enable = false;
          };
          projects = {
            project-nvim.enable = true;
          };
          languages = {
            enableFormat = true;
            enableTreesitter = true;
            enableDAP = true;
            enableExtraDiagnostics = true;
            bash = {
              enable = true;
              lsp.enable = true;
            };
            css = {
              enable = true;
              lsp.enable = true;
            };
            go = {
              enable = true;
              lsp.enable = true;
            };
            helm = {
              enable = true;
              lsp.enable = true;
            };
            html = {
              enable = true;
            };
            markdown = {
              enable = true;
              lsp.enable = true;
            };
            python = {
              enable = true;
              lsp.enable = true;
            };
            sql = {
              enable = true;
              lsp.enable = true;
            };
            terraform = {
              enable = true;
              format = {
                type = ["terraform"];
              };
              lsp = {
                enable = true;
                servers = ["terraform-ls"];
              };
            };
            nix = {
              enable = true;
              lsp.enable = true;
            };
            yaml = {
              enable = true;
              lsp.enable = true;
              treesitter.enable = true;
            };
          };
          terminal = {
            toggleterm = {
              enable = true;
              lazygit.enable = true;
            };
          };
          utility = {
            direnv = {
              enable = true;
            };
          };
        };
      };
    };
  };
}
