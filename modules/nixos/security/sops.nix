{ inputs, ... }:
{
  imports = [ inputs.sops-nix.nixosModules.sops ];

  sops = {
    defaultSopsFormat = "yaml";
    defaultSopsFile = inputs.secrets + "/secrets.yaml";
    age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];
    age.keyFile = "/var/lib/sops/keys.txt";

    secrets = {
      "networks/wifi_1/ssid" = { };
      "networks/wifi_1/psk" = { };
      "duckdns/token" = { };
    };
  };
}
