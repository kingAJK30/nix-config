{ inputs, ... }: {
  flake.modules.nixos.stylix = { lib, pkgs, ... }: {
    imports = [ inputs.stylix.nixosModules.stylix ];

    stylix = {
      enable = true;
      image = lib.mkDefault ../../wallpapers/caspar-david-friedrich-wanderer-above-the-sea-of-fog.jpg;
      polarity = lib.mkDefault "light";

      fonts = {
        monospace = {
          package = pkgs.nerd-fonts.jetbrains-mono;
          name = "JetBrainsMono Nerd Font Mono";
        };
        sizes.terminal = 12;
      };
    };
  };
}
