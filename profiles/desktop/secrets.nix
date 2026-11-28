{ config, username, ... }:
let
  inherit (config.users.users.${username}) home;
in
{
  sops = {
    age = {
      keyFile = "${home}/.config/sops/age/keys.txt";
      sshKeyPaths = [ "${home}/.ssh/id_ed25519" ];
    };

    secrets."doco-cd/age-key" = {
      mode = "0400";
      key = "age_key";
      sopsFile = ./secrets/keys.yaml;
    };
  };
}
