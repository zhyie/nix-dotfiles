{
  lib,
  inputs,
  nixos,
  # hostConfig,
  ...
}:

# let
#   inherit (lib) elem optionals;
# in
{
  imports = [
    nixos.common
    nixos.hardware
    nixos.security
    nixos.services
    nixos.sessions
    nixos.themes
  ]
  # ++ optionals (elem "zhyie" hostConfig.users) [ nixos.security.sudo ]
  #
  ;

  services = {
    openssh.enable = true;
    fail2ban.enable = true;
  };

  /**
    Set pre-configured nanorc with lib.mkDefault,
    so hosts can override the nano configuration.
  */
  programs.nano.nanorc = lib.mkDefault (lib.readFile "${inputs.dotfiles}/.nanorc");
}
