{ config, inputs, ... }: {
  flake.modules.nixos.engineering = { pkgs, ... }: {
    services.flatpak.packages = [ "com.bambulab.BambuStudio" ];
    home-manager.sharedModules = [ config.flake.modules.homeManager.engineering ];
  };

  flake.modules.homeManager.engineering = { pkgs, lib, ... }: {
    home.packages = with pkgs; [
      openscad
    ];
  };
}
