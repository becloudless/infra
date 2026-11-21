{
  bcl.global = {
    name = "bcl";
    domain = "bcl.tf";
    git = {
      publicKey = "ssh-ed25519 TODO-host-key-of-forgejo.bcl.tf";
      repository = "git@forgejo.bcl.tf:bcl/infra.git";
    };
    admins = {
      n0rad = {
        sshPublicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILvM8t4hXJxjBzrUS5FhAQ/TD9TJscT7CyLKFSOjZjj4";
      };
    };
  };
}
