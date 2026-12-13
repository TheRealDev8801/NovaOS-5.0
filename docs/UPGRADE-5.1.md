# NovaOS 5.1 upgrade notes

NovaOS 5.1 is a pre-release. Back up your data and test the ISO in a virtual machine before installing it.

## Existing NovaOS 5.0 installs

There is no signed NovaOS package repository yet. `nova update` upgrades packages from the configured Arch repositories; it does not upgrade NovaOS tools, installer files, or default desktop configuration. For the complete 5.1 system, use the 5.1 ISO and perform a fresh install after backing up your files. The installer erases the selected disk.

New desktop defaults are installed into `/etc/skel` and do not overwrite existing files in a user's home directory. Existing users can selectively copy the updated configs from `/etc/skel/.config/` after backing up their current settings.

## Installer and security changes

- The installer accepts unattended answers as plain `KEY=value` lines in a root-owned config file that is not accessible to group or other users. Do not use shell quoting or source this file.
- Unattended installs require both `DISK` and an identical `CONFIRM_DISK` value. Only use this for disposable test disks.
- The new account receives the requested user password; the root account is locked. Use `sudo` from the account created during installation.
- LUKS encryption now prompts for its passphrase during boot. The passphrase is no longer copied into the initramfs as an unlock key.
- The CI-only unattended installer starts from a systemd credential, not a kernel command-line option.
- ARM64 test images force a password change at the local console on first login and disable password-based SSH by default.

Example unattended config for a disposable VM:

```text
AUTO=1
DISK=/dev/vda
CONFIRM_DISK=/dev/vda
EDITION=desktop
HOST=novatest
NEWUSER=nova
PASS=replace-this-test-password
TZ_=UTC
LOCALE=en_US.UTF-8
KEYMAP=us
ENC=n
```

Create the file as root with mode `600`; it contains a plaintext password and must never be reused on a real system.

## Known limitations

- The installer supports x86_64 UEFI systems. ARM64 images remain experimental and use a separate build path.
- Snapper snapshots are file-level recovery points, not atomic system images. Updates only create a pre-upgrade snapshot when Snapper is configured.
- The desktop and installer still need validation on physical hardware. Keep independent backups.
