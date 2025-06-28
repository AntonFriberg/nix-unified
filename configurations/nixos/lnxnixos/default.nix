# See /modules/nixos/* for actual settings
# This file is just *top-level* configuration.
{flake, ...}: let
  inherit (flake) inputs;
  inherit (inputs) self;
in {
  imports = [
    self.nixosModules.default
    self.nixosModules.gui
    inputs.nixos-hardware.nixosModules.framework-amd-ai-300-series
    ./configuration.nix
  ];

  # Enable speaker enhancement from nixos-hardware for Framework Laptop 13
  hardware.framework.laptop13.audioEnhancement.enable = true;
}
