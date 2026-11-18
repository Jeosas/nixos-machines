#!/bin/bash

export PATH="$HOME/bin:$PATH"
export EDITOR="nvim"

dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=sway
