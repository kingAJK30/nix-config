{ config, inputs, ... }: {
  flake.modules.nixos.nvim = { ... }: {
    home-manager.sharedModules = [
      config.flake.modules.homeManager.nvim
    ];
  };

  flake.modules.homeManager.nvim = { pkgs, ... }: {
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
          markdown.enable = true;
        };
      };

      extraPackages = with pkgs; [
        nil
        nixfmt
        lua-language-server
      ];

      config.options = ''
        vim.opt.list = false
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
    };
  };
}
