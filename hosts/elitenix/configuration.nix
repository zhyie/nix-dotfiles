{ pkgs, ... }:
{
  modules = {
    laptop.enable = true;
    gaming.enable = true;

    backlight.keycodes = {
      increase = 225;
      decrease = 224;
    };

    graphical = {
      xserver.dwm = true;
      wayland.niri = true;
      display.manager = "ly";
    };
  };

  hardware = {
    graphics.extraPackages = [ pkgs.vpl-gpu-rt ];
  };

  programs = {
    steam.enable = true;
  };

  services = {
    ollama = {
      enable = true;
      listenAddress = "127.0.0.1:11434";
      loadModels = [ "qwen3.5:4b" ];
    };

    open-webui = {
      enable = true;
      port = 8080;
      environment = {
        OLLAMA_BASE_URL = "http://127.0.0.1:11434";
        WEBUI_AUTH = "True";
      };
    };

    #: Prevents overheating on Intel CPUs
    tlp = {
      enable = true;
      settings = {
        # USB_AUTOSUSPEND = 1;
        USB_DENYLIST = "1ea7:0064";

        #: Performance scaling
        CPU_SCALING_GOVERNOR_ON_AC = "performance";
        CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

        CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
        CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";

        CPU_MIN_PERF_ON_AC = 0;
        CPU_MAX_PERF_ON_AC = 100;
        CPU_MIN_PERF_ON_BAT = 0;
        CPU_MAX_PERF_ON_BAT = 60;

        # Laptop runs hot when on power but not on battery
        # This tells tlp to always run in battery mode
        # TLP_DEFAULT_MODE = "BAT";
        # TLP_PERSISTENT_DEFAULT = 1;
      };
    };
  };

  virtualisation = {
    waydroid = {
      enable = true;
      # Newer kernel versions may need
      package = pkgs.waydroid-nftables;
    };
  };

  time.timeZone = "Asia/Manila";
  i18n.extraLocales = [ "tl_PH.UTF-8/UTF-8" ];
  #######################################
  #   OFF LIMIT  SYSTEM STATE VERSION   #
  #######################################
  # Do NOT change, unless all the changes it would make to a configuration
  # have been manually inspected and the data is migrated accordingly.
  # For more information, see `man configuration.nix` or
  # https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion.
  system.stateVersion = "25.11";
  # Help is available in the configuration.nix(5) man page, on
  # https://search.nixos.org/options and in the NixOS manual (`nixos-help`).
}
