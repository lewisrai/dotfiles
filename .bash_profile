export HISTSIZE=99

export ELECTRON_OZONE_PLATFORM_HINT=auto
export QT_QPA_PLATFORM=wayland
export QT_QPA_PLATFORMTHEME=qt6ct

export PIPEWIRE_LATENCY=256/48000
export PROTON_ENABLE_WAYLAND=1
export SDL_VIDEO_DRIVER=wayland

sed -i -e 's|refresh = 165|refresh = 60|' ~/.config/mango/config.toml

if [[ "$(tty)" == "/dev/tty1" ]]; then
    mango
fi
