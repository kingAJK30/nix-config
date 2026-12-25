{ config, inputs, ... }: {
  flake.modules.nixos.gaming = { pkgs, ... }: {
    programs.steam = {
      enable = true;

      extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];
    };

    # Lets games render at native resolution on scaled outputs. Used per game:
    # gamescope -W 3840 -H 2160 -r 120 -f -- %command%
    programs.gamescope.enable = true;

    services.flatpak.packages = [ "org.vinegarhq.Sober" ];

    home-manager.sharedModules = [ config.flake.modules.homeManager.gaming ];
  };

  flake.modules.homeManager.gaming = { pkgs, lib, ... }: {
    home.packages = with pkgs; [
      prismlauncher
    ];
  };
}
