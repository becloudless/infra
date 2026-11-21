# BeCloudLess infrastructure

Infra of the `becloudless` organization (domain `bcl.tf`), built using [bcl](https://github.com/becloudless/becloudless).

| system | where | role | address |
|---|---|---|---|
| `bcl1` | VM | kube, cluster `bcl` (1 master) | `192.168.60.1/24` |

## Install bcl1

1. Boot the VM `bcl1` on the bcl install ISO.
2. From this repo, with the admin ssh key (`~/.config/bcl/secrets`):

```bash
bcl nixos install --host <ip of the installer>
```

The system is found by the VM uuid (`bcl.system.id.motherboardUuid`), the group host key is extracted from
`nixos/modules/nixos/groups/bcl/default.secrets.yaml`.

## TODO

- `bcl.global.git.publicKey` of `nixos/modules/nixos/global/default.nix`: host key of `forgejo.bcl.tf` (placeholder).
- `terraform/` is not created yet.
