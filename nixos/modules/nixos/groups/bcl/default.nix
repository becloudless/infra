{ config, lib, ... }:
{
  config = lib.mkMerge [
    { bcl.group.knownGroups = [ "bcl" ]; }
    (lib.mkIf (config.bcl.group.name == "bcl") {
      bcl.role.name = "kube";

      bcl.network.cidr = "192.168.60.0/24";

      bcl.role.kube = {
        clusterName = "bcl";
        masterNodeCount = 1;
      };

      bcl.role.secretFile = ./default.secrets.yaml;
    })
  ];
}
