{ config, ... }: {
  flake.modules.nixos.logitech = { lib, ... }: {
    programs.solaar = {
      enable = true;
      # Runs in the tray and reapplies settings when the mouse reconnects.
      userService.enable = lib.mkDefault true;
    };

    home-manager.sharedModules = [ config.flake.modules.homeManager.logitech ];
  };

  flake.modules.homeManager.logitech = { pkgs, lib, ... }: {
    # Read-only, so changes made in the Solaar GUI last only until it restarts.
    # Matches any MX Master 3S on bluetooth, since no unit ID is set.
    xdg.configFile."solaar/config.yaml".text = ''
      - ${pkgs.solaar.version}
      - _NAME: MX Master 3S
        _modelId: B03400000000
        _sensitive: {}
        # 82 middle, 83 back, 86 forward, 195 gesture, 196 mode shift; 1 = diverted
        divert-keys: {82: 0, 83: 0, 86: 0, 195: 0, 196: 1}
        dpi: 1000
        hires-scroll-mode: false
        hires-smooth-invert: false
        hires-smooth-resolution: true
        scroll-ratchet: 2 # 1 = free spin, 2 = ratcheted
        smart-shift: 10 # flick speed that triggers free spin; 50 = never
        thumb-scroll-invert: false
        thumb-scroll-mode: false
    '';

    xdg.configFile."solaar/rules.yaml".text = ''
      %YAML 1.3
      ---
      - Key: [Smart Shift, pressed]
      - Execute: [${lib.getExe pkgs.playerctl}, play-pause]
      ...
    '';
  };
}
