#!/bin/bash

if grep 'refresh = 60' ~/.config/mango/config.toml; then
    sed -i -e 's|refresh = 60|refresh = 165|' ~/.config/mango/config.toml
    mmsg dispatch reload_config
    asusctl armoury set panel_overdrive 1
    asusctl profile set performance
    notify-send -h string:tag:gamemode "Game Mode: on"
else
    sed -i -e 's|refresh = 165|refresh = 60|' ~/.config/mango/config.toml
    mmsg dispatch reload_config
    asusctl armoury set panel_overdrive 0
    asusctl profile set quiet
    notify-send -h string:tag:gamemode "Game Mode: off"
fi
