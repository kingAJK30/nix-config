{ config, inputs, ... }: {
  flake.modules.nixos.coding = { pkgs, ... }: {
    home-manager.sharedModules = [ config.flake.modules.homeManager.coding ];
  };

  flake.modules.homeManager.coding = { pkgs, lib, ... }: {
    home.packages = with pkgs; [
      nodejs

      # C
      gcc
      gnumake
      clang-tools

      # Documentation
      man
      man-pages
      man-pages-posix
      glibcInfo
    ];
  };
}
