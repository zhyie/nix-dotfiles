{
  imports = [
    #: Audio
    ./pipewire.nix

    #: Bluetooth
    ./bluetooth.nix

    #: Backlight
    ./brightnessctl.nix

    #: Input
    ./input

    #: Printing and Scanner
    ./printing.nix
    ./sane.nix
  ];
}
