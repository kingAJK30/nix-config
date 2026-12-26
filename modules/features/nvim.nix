{ config, inputs, ... }: {
  flake.modules.nixos.nvim = { ... }: {
    home-manager.sharedModules = [
      config.flake.modules.homeManager.nvim
    ];
  };

  flake.modules.homeManager.nvim = { lib, pkgs, ... }: {
    imports = [
      inputs.lazyvim.homeManagerModules.default
    ];

    stylix.targets.neovim.enable = true;

    programs.lazyvim = {
      enable = true;

      extras = {
        lang = {
          nix.enable = true;

          clangd = {
            enable = true;
            installDependencies = true;
          };

          python = {
            enable = true;
            installDependencies = true;
            installRuntimeDependencies = true;
          };

          rust = {
            enable = true;
            installDependencies = true;
            installRuntimeDependencies = true;
          };

          typescript = {
            enable = true;
            installDependencies = true;
            installRuntimeDependencies = true;
          };

          go = {
            enable = true;
            installDependencies = true;
            installRuntimeDependencies = true;
          };

          json.enable = true;
          yaml.enable = true;
          toml.enable = true;
          markdown.enable = true;
          git.enable = true;
        };

        dap.core.enable = true;
        test.core.enable = true;
        formatting.prettier.enable = true;
        editor = {
          inc-rename.enable = true;
          outline.enable = true;
        };
        ui.treesitter-context.enable = true;
      };

      # Mason is disabled, so every tool an extra refers to must be listed here.
      extraPackages = with pkgs; [
        # Language servers
        bash-language-server
        lua-language-server
        marksman
        nixd
        pyright
        qt6.qtdeclarative # qmlls
        taplo
        vscode-langservers-extracted # JSON
        vtsls
        yaml-language-server

        # Formatters and linters
        clippy
        gotools # goimports
        nixfmt
        prettier
        rustfmt
        shellcheck
        shfmt
        statix
        stylua

        # Debugging
        python3
        python3Packages.debugpy
        vscode-extensions.vadimcn.vscode-lldb.adapter # codelldb
        # LazyVim calls the JS debugger by its Mason name.
        (writeShellScriptBin "js-debug-adapter" ''
          exec ${lib.getExe vscode-js-debug} "$@"
        '')
      ];

      treesitterParsers = with pkgs.vimPlugins.nvim-treesitter-parsers; [
        qmljs
      ];

      config.options = ''
        vim.opt.list = false
      '';

      # VSCode shortcuts on keys Vim leaves free or rarely needs.
      config.keymaps = ''
        local map = vim.keymap.set
        map("n", "<C-p>", "<leader><space>", { desc = "Find Files", remap = true })
        map("n", "<C-S-p>", function() Snacks.picker.commands() end, { desc = "Command Palette" })
        map("n", "<C-S-f>", "<leader>/", { desc = "Search in Project", remap = true })
        map("n", "<F2>", "<leader>cr", { desc = "Rename Symbol", remap = true })
        map({ "n", "x" }, "<C-.>", function() vim.lsp.buf.code_action() end, { desc = "Quick Fix" })
      '';

      # Prettier would otherwise reflow prose on every save.
      config.autocmds = ''
        vim.api.nvim_create_autocmd("FileType", {
          pattern = { "markdown", "markdown.mdx" },
          callback = function(ev) vim.b[ev.buf].autoformat = false end,
        })
      '';

      plugins.colorscheme = ''
        return {
          {
            "LazyVim/LazyVim",
            opts = {
              colorscheme = function() end,
            },
          },
        }
      '';

      # LazyVim enables blink.cmp implicitly, so lazyvim-nix misses it and it is
      # cloned at runtime. Use the nixpkgs build, which has the native matcher.
      # (The coding.blink extra would build it from source without the matcher.)
      plugins.completion = ''
        return {
          { "rafamadriz/friendly-snippets", dir = "${pkgs.vimPlugins.friendly-snippets}", lazy = true },
          {
            "saghen/blink.cmp",
            dir = "${pkgs.vimPlugins.blink-cmp}",
            opts = { signature = { enabled = true } },
          },
          -- blink shows signature help; avoid a second popup from noice
          { "folke/noice.nvim", opts = { lsp = { signature = { enabled = false } } } },
        }
      '';

      # Dependencies of the debug and test extras that lazyvim-nix does not
      # package; without this lazy.nvim clones them at runtime.
      plugins.nix-managed = ''
        return {
          { "fredrikaverpil/neotest-golang", dir = "${pkgs.vimPlugins.neotest-golang}", lazy = true },
          { "leoluz/nvim-dap-go", dir = "${pkgs.vimPlugins.nvim-dap-go}", lazy = true },
          { "mfussenegger/nvim-dap-python", dir = "${pkgs.vimPlugins.nvim-dap-python}", lazy = true },
          { "nvim-neotest/neotest-python", dir = "${pkgs.vimPlugins.neotest-python}", lazy = true },
          { "nvim-neotest/nvim-nio", dir = "${pkgs.vimPlugins.nvim-nio}", lazy = true },
          { "theHamsta/nvim-dap-virtual-text", dir = "${pkgs.vimPlugins.nvim-dap-virtual-text}", lazy = true },
        }
      '';

      plugins.ide = ''
        return {
          {
            "neovim/nvim-lspconfig",
            opts = {
              servers = {
                bashls = {},
                qmlls = {
                  cmd = {
                    "qmlls",
                    "-I", "${pkgs.qt6.qtdeclarative}/lib/qt-6/qml",
                    "-I", "${pkgs.quickshell}/lib/qt-6/qml",
                  },
                },
                nil_ls = { enabled = false },
                nixd = {
                  settings = {
                    nixd = {
                      nixpkgs = { expr = "import (builtins.getFlake (toString ./.)).inputs.nixpkgs { }" },
                      options = {
                        nixos = {
                          expr = "(builtins.head (builtins.attrValues (builtins.getFlake (toString ./.)).nixosConfigurations)).options",
                        },
                        home_manager = {
                          expr = "(builtins.head (builtins.attrValues (builtins.getFlake (toString ./.)).nixosConfigurations)).options.home-manager.users.type.getSubOptions [ ]",
                        },
                      },
                    },
                  },
                },
              },
            },
          },
          {
            "mfussenegger/nvim-lint",
            opts = { linters_by_ft = { markdown = {} } },
          },
          {
            "mfussenegger/nvim-dap",
            opts = function()
              -- codelldb listens on IPv4 only, but LazyVim dials "localhost",
              -- which resolves to ::1 first.
              require("dap").adapters.codelldb = {
                type = "server",
                host = "127.0.0.1",
                port = "''${port}",
                executable = { command = "codelldb", args = { "--port", "''${port}" } },
              }
            end,
            keys = {
              { "<F5>", function() require("dap").continue() end, desc = "Debug: Start/Continue" },
              { "<F9>", function() require("dap").toggle_breakpoint() end, desc = "Debug: Breakpoint" },
              { "<F10>", function() require("dap").step_over() end, desc = "Debug: Step Over" },
              { "<F11>", function() require("dap").step_into() end, desc = "Debug: Step Into" },
            },
          },
        }
      '';
    };
  };
}
