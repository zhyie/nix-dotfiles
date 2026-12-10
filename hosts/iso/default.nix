{ self, ... }:
{
  imports = [
    ./iso.nix
    (self + hosts/elitenix/configuration)

  ];
}
