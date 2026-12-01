
# ansible-decent-base

This is base playbook for setting up Debian GNU/Linux machine with decent security and performance defaults. This can be run against both desktops and servers.

For desktops, check out [ansible-decent-desktop](https://github.com/komachi/ansible-decent-desktop)

For setting up an OpenWRT home router, check out [ansible-decent-router](https://github.com/komachi/ansible-decent-router)

## What does it do?

- Installs [stubby](https://github.com/getdnsapi/stubby) + [unbound](https://github.com/NLnetLabs/unbound) for resolving DNS
- Installs [Tor](https://torproject.org) and [i2pd](https://i2pd.website)
- Set up [apt-transport-tor](https://salsa.debian.org/apt-team/apt-transport-tor) to get all apt updates via [Tor network](https://torproject.org)
- Configures [extrepo](https://manpages.debian.org/extrepo) also with onionized repos
- Sets up [podman](https://podman.io)
- Installs [chrony](https://chrony-project.org)
- Installs [Python](https://python.org)
- Configures journald to not keep old logs
- Enables [unattended-upgrades](https://wiki.debian.org/action/show/PeriodicUpdates)
- Configures [AppArmor](https://www.apparmor.net)
- Enables [seccomp sandboxing](https://en.wikipedia.org/wiki/Seccomp) for [APT](https://wiki.debian.org/AptCLI)
- Enables [silent boot](https://wiki.archlinux.org/index.php/Silent_boot)
- Disables [watchdog](https://wiki.archlinux.org/title/Improving_performance#Watchdogs)
- Set up timezone, locale, keyboard settings
- Installs some hardering packages, like [tirdad](https://github.com/Kicksecure/tirdad) and [jitterentropy-rngd](https://www.chronox.de/jent/)
- Installs some utilities like [micro](https://micro-editor.github.io), [bat](https://github.com/sharkdp/bat), [lsd](https://github.com/lsd-rs/lsd), [duf](https://github.com/muesli/duf), [wget](https://www.gnu.org/software/wget/), [curl](https://curl.se/), [htop](https://htop.dev), [unar](https://theunarchiver.com/command-line), etc.
- Installs [oomd](https://github.com/facebookincubator/oomd)
- Enables [zswap](https://en.wikipedia.org/wiki/Zswap)
- Enables [TCP Fast Open](https://en.wikipedia.org/wiki/TCP_Fast_Open)
- Disables [core dumps](https://en.wikipedia.org/wiki/Core_dump)
- Disables some kernel modules according to [GrapheneOS list](https://github.com/GrapheneOS/infrastructure/blob/main/modprobe.d/local.conf)
- Sets basic [nftables](https://nftables.org) firewall rules
- Uses [recommended settings from Linux Kernel Self-Protection Project](https://kspp.github.io/Recommended_Settings)
- Applies `os_hardening` and `ssh_hardening` playbooks from [DevSec Hardening Framework](https://dev-sec.io/)

## Install deps

```sh
make deps
```

## Run locally

```sh

make run_local
```

## Run

```sh

make run
```

## Lint

```sh
make lint
```
