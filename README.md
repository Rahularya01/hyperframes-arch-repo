# hyperframes-studio-bin (Arch Linux / pacman repository)

Auto-updated pacman repository for the [HyperFrames Studio](https://hyperframes.studio)
desktop app (Linux x86_64).

A GitHub Actions workflow runs daily, checks upstream's
[`latest.json`](https://static.heygen.ai/hyperframes-oss/desktop/latest.json),
bumps the package version, rebuilds it in an Arch Linux container, and publishes
the pacman database and package to the `rolling` release.

## Install

Add this to `/etc/pacman.conf`:

```ini
[hyperframes]
SigLevel = Optional TrustAll
Server = https://github.com/Rahularya01/hyperframes-arch-repo/releases/download/rolling
```

Then:

```bash
sudo pacman -Sy hyperframes-studio-bin
```

## Update

```bash
sudo pacman -Syu
```

Or with yay/paru:

```bash
yay -Syu
```

Because this is a regular pacman repository, `yay -S hyperframes-studio-bin`
also finds it.

## Notes

- Packages are built from the official upstream `.deb` pinned by sha256.
- The repository is unsigned (`SigLevel = Optional TrustAll`).
- The desktop app itself does not self-update for deb installs; updates come
  through pacman.
