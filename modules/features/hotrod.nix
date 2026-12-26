{ config, inputs, ... }: {
  flake.modules.nixos.hotrod = { ... }: {
    imports = [ inputs.hotrod.nixosModules.default ];
    services.hotrod.enable = true;
    home-manager.sharedModules = [ config.flake.modules.homeManager.hotrod ];
  };

  flake.modules.homeManager.hotrod =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      overlay = inputs.hotrod.packages.${pkgs.stdenv.hostPlatform.system}.overlay;
      sway = config.wayland.windowManager.sway;
    in
    {
      home.packages = [ overlay ];

      wayland.windowManager.sway.config = lib.mkIf sway.enable {
        startup = [ { command = "${lib.getExe overlay} --background"; } ];
        keybindings = lib.mkOptionDefault {
          "${sway.config.modifier}+i" = lib.mkDefault "exec ${lib.getExe overlay}";
        };
      };
    };
}
