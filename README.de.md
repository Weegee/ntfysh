# ntfysh
English: [README.md](README.md)

Arch-Linux-Paket mit dem Programm von [ntfy](https://ntfy.sh) (Push-Nachrichten aufs Handy oder den Rechner) aus dem Upstream-Release, für x86_64.

## Installation

Voraussetzung: die Paketquelle p94, eingerichtet mit dem Paket `p94-client` ([p94-repo](https://github.com/Weegee/p94-repo)).

1. Paket installieren:

   ```fish
   sudo pacman -S p94/ntfysh
   ```

2. Version prüfen:

   ```fish
   ntfy --version
   ```

   ```text
   ntfy version 2.39.0
   ```

`p94/` wählt dieses Paket auch dann, wenn eine andere Paketquelle eines mit gleichem Namen hat.

Zum Selbstbauen brauchst du `base-devel`:

```fish
make dist
mkdir -p ~/Temp/ntfysh-build
cp dist/ntfysh-*.tar packaging/arch/PKGBUILD ~/Temp/ntfysh-build
env -C ~/Temp/ntfysh-build makepkg -s
```

## Inhalt des Pakets

| Pfad | Inhalt |
| --- | --- |
| `/usr/bin/ntfy` | das Programm von Upstream (Server und Client) |
| `/usr/lib/systemd/system/ntfy.service`, `ntfy-client.service` | die Units von Upstream, laufen als Benutzer `ntfy` |
| `/usr/lib/systemd/user/ntfy-client.service` | die Unit von Upstream für den Client in deinem eigenen Konto |
| `/usr/lib/sysusers.d/ntfy.conf` | der Systembenutzer `ntfy` |
| `/etc/ntfy/server.yml`, `client.yml` | die Vorlagen von Upstream; geänderte Kopien bleiben bei Updates erhalten (Sicherungsdateien) |

Das Paket startet nichts. Schreibe zuerst deine Konfiguration, dann:

```fish
sudo systemctl enable --now ntfy
```

## Updates

Eine neue Upstream-Version braucht ein neues Release dieses Pakets. Der Bau vergleicht den Download mit einer festen SHA256-Summe und der Prüfsummenliste von Upstream; eine Signatur veröffentlicht Upstream nicht. ntfy steht unter Apache-2.0 oder GPL-2.0, die Paketierung unter GPL-3.0-or-later. Änderungen: [CHANGELOG.md](CHANGELOG.md).

## Mit einem LLM erstellt

Claude, ein großes Sprachmodell (LLM) von Anthropic, hat die Paketierung und ihre Doku geschrieben. ntfy selbst stammt von seinen Autoren. Der Maintainer gab die Richtung vor und traf die Entscheidungen.
