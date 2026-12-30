#!/bin/bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/43/x86_64/repoview/index.html&protocol=https&redirect=1

# this installs a package from fedora repos
dnf5 install -y xr-hardware

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

#### Example for enabling a System Unit File

systemctl enable podman.socket

### Valance
VALANCE_COMMIT=d2ecf6a04d3b5d4f752bfae5a4af85ddc6f35884
VALANCE_DIR=/usr/share/plasma/plasmoids/io.github.aurora_stfm.valance

git clone https://github.com/Aurora-StFM/valance-kp.git /tmp/valance
git -C /tmp/valance checkout "$VALANCE_COMMIT"
mkdir -p "$VALANCE_DIR"
cp -r /tmp/valance/package/. "$VALANCE_DIR/"
test -f "$VALANCE_DIR/metadata.json"

### Branding
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="Bauxite"/' /usr/lib/os-release
sed -i 's/^Name=.*/Name=Bauxite/' /etc/xdg/kcm-about-distrorc

# Abort build if edits failed
grep -q '^PRETTY_NAME="Bauxite"$' /usr/lib/os-release
grep -q '^Name=Bauxite$' /etc/xdg/kcm-about-distrorc

### Add Valance to the default panel
PANEL_LAYOUT=/usr/share/plasma/layout-templates/org.kde.plasma.desktop.defaultPanel/contents/layout.js
sed -i '/^panel.addWidget("org.kde.plasma.systemtray")/i panel.addWidget("io.github.aurora_stfm.valance")' "$PANEL_LAYOUT"
grep -q 'io.github.aurora_stfm.valance' "$PANEL_LAYOUT"
