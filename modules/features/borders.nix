{ config, ... }: {
  flake.modules.nixos.borders = { ... }: {
    home-manager.sharedModules = [ config.flake.modules.homeManager.borders ];
  };

  # Border colors come from the current theme (see quickshell.nix).
  flake.modules.homeManager.borders = { ... }: {
    wayland.windowManager.sway.config = {
      window = {
        border = 1;
        titlebar = false;
      };
      floating = {
        border = 1;
        titlebar = false;
      };
    };
  };
}
