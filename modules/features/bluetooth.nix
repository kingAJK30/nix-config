{ ... }: {
  flake.modules.nixos.bluetooth = { lib, ... }: {
    hardware.bluetooth = {
      enable = true;
      powerOnBoot = lib.mkDefault true;
    };

    # Pairing GUI (blueman-manager) and tray applet.
    services.blueman.enable = lib.mkDefault true;
  };
}
