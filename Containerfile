# Fristad common layer, Bluefin-common style: scratch image, filesystem tree
# only. Consumers COPY --from=common / / at image build time, digest-pinned.
FROM scratch

LABEL org.opencontainers.image.title="Fristad common layer" \
      org.opencontainers.image.description="Fristad configs and defaults as a scratch layer for bootc images" \
      org.opencontainers.image.source="https://github.com/HuntedRaven7/common" \
      org.opencontainers.image.licenses="MIT"

# Shared first, desktop on top (wins overlaps).
COPY system_files/shared/ /
COPY system_files/fristad/ /

# Derived paths: scripts call both bare names and $FRISTAD_PATH/bin/...
COPY system_files/fristad/usr/bin/ /usr/share/fristad/bin/
# Seed for new users.
COPY system_files/fristad/usr/share/fristad/config/ /etc/skel/.config/
COPY system_files/fristad/usr/share/fristad/applications/*.desktop /etc/skel/.local/share/applications/
COPY system_files/fristad/usr/share/fristad/default/bashrc /etc/skel/.bashrc
# systemd units from defaults.
COPY system_files/fristad/usr/share/fristad/default/systemd/system/ /usr/lib/systemd/system/
COPY system_files/fristad/usr/share/fristad/default/systemd/user/ /usr/lib/systemd/user/
