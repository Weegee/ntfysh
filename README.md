# ntfysh
Deutsch: [README.de.md](README.de.md)

Arch Linux package of the upstream binary of [ntfy](https://ntfy.sh) (push notifications to phone or desktop), for x86_64.

## Installation

Requirement: the package repository p94, set up with the package `p94-client` ([p94-repo](https://github.com/Weegee/p94-repo)).

1. Install the package:

   ```fish
   sudo pacman -S p94/ntfysh
   ```

2. Check the version:

   ```fish
   ntfy --version
   ```

   ```text
   ntfy version 2.39.0
   ```

`p94/` picks this package also when another repository has one of the same name.

To build the package yourself, you need `base-devel`:

```fish
make dist
mkdir -p ~/Temp/ntfysh-build
cp dist/ntfysh-*.tar packaging/arch/PKGBUILD ~/Temp/ntfysh-build
env -C ~/Temp/ntfysh-build makepkg -s
```

## What the package contains

| Path | Content |
| --- | --- |
| `/usr/bin/ntfy` | the upstream binary (server and client) |
| `/usr/lib/systemd/system/ntfy.service`, `ntfy-client.service` | the upstream units, run as user `ntfy` |
| `/usr/lib/systemd/user/ntfy-client.service` | the upstream unit of the client for your own account |
| `/usr/lib/sysusers.d/ntfy.conf` | the system user `ntfy` |
| `/etc/ntfy/server.yml`, `client.yml` | the upstream templates; changed copies survive updates (backup files) |

The package starts nothing. Write your configuration first, then:

```fish
sudo systemctl enable --now ntfy
```

## Updates

A new upstream version needs a new release of this package. The build checks the download against a pinned SHA256 and the upstream checksum list; upstream publishes no signature. ntfy is licensed Apache-2.0 or GPL-2.0, the packaging GPL-3.0-or-later. Changes: [CHANGELOG.md](CHANGELOG.md).

## Made with an LLM

Claude, a large language model (LLM) from Anthropic, wrote the packaging and its documentation. ntfy itself is the work of its authors. The maintainer set the direction and made the decisions.
