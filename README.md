# NovaOS 5.1: the new generation

**A fast, good-looking Linux distribution built on Arch Linux, with a polished Wayland desktop, graphical login, its own settings app, snapshot-based safety and three editions (x86_64 and experimental ARM64).**

Website: Soon · Status: **5.1 pre-release**

> **Heads-up:** NovaOS 5.1 is experimental. Test it in a virtual machine first, back up important data, and do not install it on a machine that holds data you cannot afford to lose.

---

## What is new in 5.1

- **Safer installer:** validates install inputs, requires an exact disk confirmation in unattended mode, avoids shell-evaluating its config, locks the root account, and keeps LUKS protected by a boot-time passphrase.
- **Safer updates:** `nova update` creates a Snapper pre-upgrade snapshot when Snapper is configured.
- **Desktop polish:** smoother Hyprland effects, touchpad workspace gestures, persistent icon workspaces, and a consistent launcher, lock screen, dock and notification theme.
- **New boot sequence:** layered counter-rotating light rings, a NovaOS wordmark, and a progress indicator on a deep aurora-inspired backdrop.
- **Release safeguards:** build versions are validated before they are used in release paths or metadata.

- **Graphical login screen** (greetd + ReGreet) with the NovaOS aurora wallpaper and dark theme, listing the NovaOS and NovaOS Lite sessions.
- **NovaOS Settings** (`Super` + `,`): overview, wallpaper, network, Bluetooth, sound, brightness, keyboard layout, updates, snapshots and system health.
- **Aurora desktop**: floating top bar, bottom dock, rounded windows, navy/cyan theme, translucent terminal, themed launcher and notifications.
- **NovaOS Lite**: a Wayland session (labwc, software rendering) used automatically when there is no GPU, so the desktop also works in emulators.
- **Installer**: keyboard layout choice, unattended mode, UEFI with Btrfs, optional LUKS2 encryption, snapper snapshots, boot animation.
- **Tested in CI**: every release boots each ISO, installs the server and desktop editions onto a blank virtual disk, and saves screenshots of the desktop.
- **ARM64** (experimental): disk images and live ISOs for the server and desktop editions.

## Editions

| Edition | For | Highlights |
|---|---|---|
| **Desktop** | Everyday use | Hyprland session, graphical login, Settings, Firefox, files, PipeWire audio, Bluetooth |
| **Gaming** | Playing | Desktop plus Steam, Wine, gamescope, gamemode, MangoHud, 32-bit Vulkan/Mesa stacks (x86_64 only) |
| **Server** | Headless machines | Docker, Podman, Buildah, Cockpit web dashboard, fail2ban, firewall with safe defaults |

## Quick start

1. Download an ISO from [Releases](../../releases) and check it: `sha256sum -c <file>.sha256`
2. Boot it in QEMU: `tools/run-qemu.sh x86 novaos-desktop-5.1-x86_64.iso`
3. To install, open a terminal in the live system and run `sudo nova-install`. **It erases the disk you choose.**
4. ARM64: `xz -d novaos-server-5.1-aarch64.img.xz`, then `tools/run-qemu.sh arm novaos-server-5.1-aarch64.img serial` (experimental test image; change the one-time console password at first login; password-based SSH is disabled).

Build it yourself on GitHub: Actions → *Build NovaOS ISO* → Run workflow, or publish a release and everything builds by itself.

## Using `nova`

```
nova install <pkg...>     install packages          nova snapshot [note]    create a snapshot
nova remove <pkg...>      remove packages           nova snapshots          list snapshots
nova update               upgrade the system        nova rollback <number>  undo changes since a snapshot
nova search <term>        search the repositories   nova drivers            install graphics drivers
nova doctor               check system health       nova version            print the version
```

## Desktop keybinds

| Keys | Action | Keys | Action |
|---|---|---|---|
| `Super` + `Enter` | Terminal | `Super` + `L` | Lock screen |
| `Super` + `D` | App launcher | `Super` + `C` | Control center |
| `Super` + `,` | Settings | `Super` + `X` | Power menu |
| `Super` + `Q` | Close window | `Super` + `F1` | Full keybind list |

## Status

| Area | State |
|---|---|
| ISO builds and QEMU boot to login | Working in CI |
| Unattended install and desktop screenshots in CI | New jobs, results to be confirmed |
| Graphical login, Settings app, Hyprland on real GPUs | **Untested** |
| ARM64 images and ISOs | Experimental, boot not confirmed |
| Rollback | File-level (snapper) plus GRUB snapshot entries, not image-based atomic updates |

## Roadmap

- **Next:** signed `[nova]` repository so `nova update` also delivers NovaOS updates, a theme engine, a Store GUI, more languages.
- **Later:** phone companion app for builds, a custom compositor if it proves worthwhile.

## Credits

Built on [Arch Linux](https://archlinux.org), [archiso](https://gitlab.archlinux.org/archlinux/archiso), [Hyprland](https://hyprland.org), [greetd](https://sr.ht/~kennylevinsen/greetd/), [ReGreet](https://github.com/rharish101/ReGreet), [Plymouth](https://www.freedesktop.org/wiki/Software/Plymouth/), [snapper](http://snapper.io). NovaOS is independent and not affiliated with Arch Linux.

## License

NovaOS Teams, All rights reserved.
