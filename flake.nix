{
  description = "KingAJK30's Nix Config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    #    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:denful/import-tree";

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lazyvim.url = "github:pfassina/lazyvim-nix";

    nix-doom-emacs-unstraightened = {
      url = "github:marienz/nix-doom-emacs-unstraightened";
      inputs.nixpkgs.follows = "";
    };

    emacs-overlay.url = "github:nix-community/emacs-overlay";

    rcat = {
      url = "github:KingAJK30/rcat/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    quickshell-config = {
      url = "github:KingAJK30/quickshell";
    };

    hotrod = {
      url = "github:KingAJK30/hotrod/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        inputs.flake-parts.flakeModules.modules
        (inputs.import-tree ./modules)
      ];
    };
}
