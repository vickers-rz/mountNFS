# mountNFS

macOS helper scripts for mounting and unmounting a Synology NAS NFS share.

This project is intentionally small: two double-clickable `.command` scripts for a fixed NAS export.

## Target

Current default configuration:

```text
NAS:         192.168.31.100
Export:      /volume2/02_HDD_unTar
Mount point: /Volumes/02_HDD_unTar_NFS
Protocol:    NFSv3 over TCP
Options:     vers=3,tcp,resvport,rsize=1048576,wsize=1048576,rw
```

macOS and Synology may negotiate a lower effective `rsize`/`wsize`. On this machine the observed value is `131072`.

## Usage

Double-click:

- `挂载NAS-NFS.command` to mount and verify the share
- `卸载NAS-NFS.command` to unmount it

Or run from Terminal:

```bash
./挂载NAS-NFS.command
./卸载NAS-NFS.command
```

The mount script verifies:

- the NFS mount entry
- capacity with `df -h`
- basic directory readability
- negotiated NFS parameters with `nfsstat -m`

## Optional Passwordless Sudo

The scripts call `sudo` for `mkdir`, `mount`, and `umount`. Without extra configuration, macOS asks for the administrator password.

To allow only these fixed NAS mount commands without a password, install a restricted sudoers rule:

```bash
sudo visudo -f /etc/sudoers.d/nas-nfs
```

Use the example in `sudoers/nas-nfs.example`.

Validate after editing:

```bash
sudo visudo -cf /etc/sudoers.d/nas-nfs
```

Remove the rule to restore normal password prompts:

```bash
sudo rm /etc/sudoers.d/nas-nfs
```

## Notes

- The scripts do not store passwords.
- The sudoers example is scoped to one mount point and one NAS export.
- If unmount fails, close apps or Terminal tabs currently using `/Volumes/02_HDD_unTar_NFS`, then retry.
