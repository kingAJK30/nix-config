{ config, ... }: {
  flake.modules.nixos.cursor = { ... }: {
    home-manager.sharedModules = [ config.flake.modules.homeManager.cursor ];
  };

  flake.modules.homeManager.cursor = { lib, pkgs, ... }: {
    home.pointerCursor = {
      enable = true;
      package = lib.mkDefault pkgs.posy-cursors;
      name = lib.mkDefault "Posy_Cursor";
      size = lib.mkDefault 32;
      gtk.enable = true;
      x11.enable = true;
      sway.enable = true;
    };
  };
}
