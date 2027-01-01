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

## Forgejo

Forgejo (`forgejo.bcl.tf`) is the source of this repository: flux reads `bcl/infra` with its deploy key, the machines
pull it with the host key of their group (deploy keys of `terraform/forgejo`, derived from the encrypted keys).

```bash
cd terraform/forgejo && tofu init && tofu apply
git push forgejo main # remote ssh://git@forgejo.bcl.tf/bcl/infra.git
```

## DNS

The records of `bcl.tf` (`terraform/ovh`): the apex and `mail` take the addresses of the edge nodes (`edge.lhl.tf`, also the MX), the
other names are a CNAME to it. `creds.enc.yaml` (sops) holds an OAuth2 client of the OVH account owning the zone (`client_id`,
`client_secret`), restricted by an IAM policy to the `bcl.tf` zone: the keys of the account are not in this repository.

```bash
cd terraform/ovh && tofu init && tofu apply
```
