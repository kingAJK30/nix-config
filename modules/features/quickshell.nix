{ config, inputs, ... }: {
  flake.modules.nixos.quickshell = { ... }: {
    imports = [ inputs.quickshell-config.nixosModules.default ];
    home-manager.sharedModules = [ config.flake.modules.homeManager.quickshell ];
  };

  # Also themes the desktop: colors follow the wallpaper picked in the bar.
  flake.modules.homeManager.quickshell = { lib, ... }: {
    imports = [ inputs.quickshell-config.homeManagerModules.default ];

    programs.quickshell = {
      defaultTheme = lib.mkDefault "wanderer";

      # scheme: a base24 name from https://tinted-theming.github.io/tinted-gallery/
      themes = {
        wanderer = {
          image = ../../wallpapers/caspar-david-friedrich-wanderer-above-the-sea-of-fog.jpg;
          scheme = "lichen-chartreuse-light";
        };
        sierra-nevada = {
          image = ../../wallpapers/bierstadt-among-the-sierra-nevada-mountains.jpg;
          scheme = "tomorrow-night";
        };
      };
    };
  };
}
