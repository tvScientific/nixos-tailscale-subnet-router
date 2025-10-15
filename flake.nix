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

            services.tailscale.enable = true;
            services.tailscale.openFirewall = true;
            services.tailscale.useRoutingFeatures = "server";
          }
        ];
      };
    };
}
