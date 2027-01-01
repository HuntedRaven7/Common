# common

Fristad's shared config layer, modelled on
[projectbluefin/common](https://github.com/projectbluefin/common): a scratch
OCI layer whose whole payload is a filesystem tree. It runs nothing and holds
no packages; bootc images consume it at build time, digest-pinned:

```dockerfile
FROM ghcr.io/huntedraven7/common@sha256:<digest> AS common
# in the image build:
COPY --from=common / /
```

## Layout

- `system_files/shared/` — shared by every Fristad image (workstation,
  gaming, server): `/etc` drop-ins, Flatpak remotes/preinstalls, Brewfiles,
  mise tool list, nftables, systemd presets, `ujust` recipes, completions.
- `system_files/fristad/` — the desktop: `fristad-*` commands, Hyprland and
  app configs, Quickshell shell, themes, icons, defaults, migrations.
- `agents/`, `docs/` — contributor references carried with the configs.

The Containerfile assembles both trees at the layer root (shared first,
fristad on top), plus the derived paths consumers expect: commands also at
`/usr/share/fristad/bin`, config seed at `/etc/skel/.config`, systemd units
under `/usr/lib/systemd`. One copy of each file lives in this repo; the
duplication exists only in the built layer.

Channels are `:stable` / `:testing` on `ghcr.io/huntedraven7/common`; CI
builds testing, stable comes from promotion. Consumers pin by digest — a
floating tag must never silently enter an image. Later everything moves to a
Project Fristad GitHub org; that is a rename, not a re-architecture.

## Status

Configs migrated from Fristad (PR #90 tree). Binary assets (wallpapers,
previews, icons, fonts) and symlinks cannot ride snapshot pushes and are
listed with hashes in `docs/binary-assets.md` for a real-git copy; the layer
is not complete until they land. The build workflow is staged in
`.github/workflows-pending/` until it can be moved into
`.github/workflows/`.

License: MIT, see `LICENSE` and `NOTICE` (Omarchy hardfork attribution).
