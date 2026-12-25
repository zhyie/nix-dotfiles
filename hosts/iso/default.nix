{ inputs }:
inputs.nixpkgs.lib.nixosSystem {
  system = "x86_64-linux";
  modules = [ ./iso.nix ];
}
