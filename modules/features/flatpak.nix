{ inputs, ... }: {
  flake.modules.nixos.flatpak = { lib, ... }: {
    imports = [ inputs.nix-flatpak.nixosModules.nix-flatpak ];

    services.flatpak = {
      enable = true;
      update.auto = {
        enable = lib.mkDefault true;
        onCalendar = lib.mkDefault "weekly";
      };
    };
  };
}
