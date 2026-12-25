{ modulesPath, pkgs, ... }:
{
  imports = [
    #: ISO Image
    # (modulesPath + "/installer/cd-dvd/iso-image.nix")
    (modulesPath + "/installer/cd-dvd/installation-cd-minimal.nix")
  ];

  environment.systemPackages = [ pkgs.neovim ];

  # isoImage = {
  #   makeEfiBootable = true;
  #   makeUsbBootable = true;
  # };
}
