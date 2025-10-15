{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs =
    { nixpkgs, ... }:
    {
      nixosConfigurations.default = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        modules = [
          {
            imports = [ "${nixpkgs}/nixos/maintainers/scripts/ec2/amazon-image.nix" ];
            virtualisation.diskSize = "auto";
            system.stateVersion = nixpkgs.lib.trivial.release;

            system.autoUpgrade.enable = true;
            system.autoUpgrade.dates = "daily";
            system.autoUpgrade.allowReboot = true;
            system.autoUpgrade.rebootWindow = {
              lower = "01:00";
              upper = "03:00";
            };
            system.autoUpgrade.randomizedDelaySec = "10min";
            system.autoUpgrade.operation = "boot";
            system.autoUpgrade.flake = "github:tvScientific/nixos-tailscale-subnet-router#default";

            services.tailscale.enable = true;
            services.tailscale.openFirewall = true;
            services.tailscale.useRoutingFeatures = "server";
          }
        ];
      };
    };
}
