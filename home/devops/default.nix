{ ... }: {
  imports = [
    ./act.nix
    ./aws.nix
    ./azure.nix
    ./fluxcd.nix
    ./gcloud.nix
    ./kubernetes.nix
    ./pulumi.nix
    ./terraform.nix
  ];
}
