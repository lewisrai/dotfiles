#!/bin/bash

if [ "$(id -u)" -eq 0 ]; then
    exit 1
fi

set -eo pipefail

install=(
    '7zip'
    'bash-completion'
    'breeze-icons'
    'btop'
    'faugus-launcher'
    'foot'
    'fcitx5-im'
    'fcitx5-mozc'
    'gvfs'
    'gvfs-mtp'
    'helium-browser-bin'
    'kew'
    'lact'
    'lazygit'
    'mangohud'
    'mangowm'
    'mimalloc'
    'nvim'
    'nwg-look'
    'otf-firamono-nerd'
    'pipewire-alsa'
    'pipewire-pulse'
    'poppler-glib'
    'prismlauncher'
    'proton-cachyos-slr'
    'pwvucontrol'
    'qbittorrent'
    'quickshell'
    'qt6ct'
    'scx-scheds'
    'steam'
    'wireguard-tools'
    'xdg-desktop-portal-wlr'
)

remove=(
    'linux-cachyos-lts'
    'linux-cachyos-lts-headers'
    'linux-cachyos-lts-nvidia-open'
)

sudo sed -i -e 's|timeout 5|timeout 0|' /boot/loader/loader.conf
sudo sed -i -e 's|splash"|vt.default_red=30,243,166,249,137,203,137,205,30,243,166,249,137,203,137,205 vt.default_grn=30,139,227,226,180,166,220,214,30,139,227,226,180,166,220,214 vt.default_blu=46,168,161,175,250,247,235,244,46,168,161,175,250,247,235,244 vt.cur_default=0x641517 ipv6.disable=1 kexec_load_disabled split_lock_detect=off systemd.zram=0"|' /etc/sdboot-manage.conf

mkdir -p ~/desktop/ ~/documents/ ~/downloads/ ~/music/ ~/pictures/ ~/public/ ~/templates/ ~/videos/

sudo pacman -Rsn "${remove[@]}" --noconfirm

sudo pacman -Syyu "${install[@]}" --noconfirm
sudo pacman -Scc --noconfirm

sudo sed -i -e 's|scx_cosmos|scx_cake|' /etc/default/scx
sudo sed -i -e 's|#DNS=|DNS=9.9.9.9|' -e 's|#FallbackDNS.*|FallbackDNS=149.112.112.112|' /etc/systemd/resolved.conf

sudo systemctl enable --now scx.service
sudo systemctl mask ananicy-cpp.service

rm -rf .git/

sudo mkdir -p /mnt/data/

sed -i -e 's|/laptop/|/desktop/|' ~/.config/btop/btop.conf
sed -i -e 's|"gb"|"us"|' -e '/xkb_rules_options/d' -e 's|name = "^eDP-1$"|name = "^DP-2$"|' -e 's|height = 1600|height = 1440|' -e 's|refresh = 60|refresh = 180|' -e 's|vrr = 0|vrr = 1|' ~/.config/mango/config.toml
sed -i -e 's|/laptop/|/desktop/|' ~/.config/qt6ct/qt6ct.conf
sed -i -e 's|eDP-1|DP-2|' ~/.config/quickshell/Modules/BarActiveTag.qml
sed -i -e 's|wallpaper-laptop|wallpaper-desktop|' ~/.config/quickshell/Modules/Lock.qml
sed -i -e 's|wallpaper-laptop|wallpaper-desktop|' ~/.config/quickshell/shell.qml

cat << 'EOF' | sudo tee -i /etc/pipewire/pipewire.conf.d/10-low-latency.conf
context.properties = {
  default.clock.quantum = 256
  default.clock.min-quantum = 256
  default.clock.max-quantum = 256

  default.clock.rate = 48000
  default.clock.allowed-rates = [ 48000 ]
}
EOF

mkdir -p /etc/wireplumber/wireplumber.conf.d/

cat << 'EOF' | sudo tee -i /etc/wireplumber/wireplumber.conf.d/10-devices.conf
monitor.alsa.rules = [
  {
    matches = [
      { device.name = "alsa_card.pci-0000_07_00.1" }
    ]
    actions = {
      update-props = {
        device.disabled = true
      }
    }
  }
  {
    matches = [
      { node.name = "~alsa_(output|input).*" }
    ]
    actions = {
      update-props = {
        session.suspend-timeout-seconds = 0
      }
    }
  }
]
EOF

sudo sdboot-manage gen
