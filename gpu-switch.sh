#!/bin/bash

if [ "$(id -u)" -ne 0 ]; then
    exit 1
fi

if asusctl armoury get gpu_mux_mode | grep -q '(1)' && asusctl armoury get dgpu_disable | grep -q '(1)'; then
    systemctl disable persist-dgpu-disable.service

    rm -f /etc/modprobe.d/persist-dgpu-disable.conf

    mv /usr/share/vulkan/icd.d/nvidia_icd.json.bak /usr/share/vulkan/icd.d/nvidia_icd.json

    asusctl armoury set gpu_mux_mode 0
    asusctl armoury set dgpu_disable 0
else
    systemctl enable persist-dgpu-disable.service

    cat << 'EOF' | tee -i /etc/modprobe.d/persist-dgpu-disable.conf
blacklist nouveau
blacklist nvidia_drm
blacklist nvidia_uvm
blacklist nvidia_modeset
blacklist nvidia
blacklist nvidia-wmi-ec-backlight
EOF

    mv /usr/share/vulkan/icd.d/nvidia_icd.json /usr/share/vulkan/icd.d/nvidia_icd.json.bak

    asusctl armoury set gpu_mux_mode 1
    asusctl armoury set dgpu_disable 1
fi
