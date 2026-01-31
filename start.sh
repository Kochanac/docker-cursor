#!/bin/bash

PROJECT_DIR="${HOME}/proj/docker-cursor/"
export display="$XDG_RUNTIME_DIR/$WAYLAND_DISPLAY" # /run/user/1000/wayland-1
export name="$WAYLAND_DISPLAY" # wayland-1

export target_dir="$1"
project_mount_args=()

if [[ -n "$target_dir" ]]; then
    if [[ -d "$target_dir" ]]; then
        # Resolve absolute path
        abs_dir=$(realpath "$target_dir")
        echo "Opening docker-cursor in $abs_dir"
    else
        echo "Directory '$target_dir' not found. Skipping mount."
        echo "Opening docker-cursor without project"
        target_dir="$HOME/ai"
    fi
else
    echo "Opening docker-cursor without project"
    target_dir="$HOME/ai"
fi

echo "Opening in directory $target_dir"

sudo docker run \
  -d \
  --rm \
  --mount type=bind,source="${display}",target="/tmp/${name}" \
  --mount type=bind,source="${HOME}/.gemini",target="/root/.gemini" \
  --mount type=bind,source="${HOME}/.config/Cursor",target="/root/.config/Cursor" \
  --mount type=bind,source="${HOME}/.config/Antigravity",target="/root/.config/Antigravity" \
  --mount type=bind,source="${target_dir}",target="/project" \
  -e XDG_RUNTIME_DIR=/tmp \
  -e WAYLAND_DISPLAY=${name} \
  -e ELECTRON_OZONE_PLATFORM_HINT=wayland \
  --device /dev/dri \
  --device /dev/snd \
  -it \
  --name docker-cursor \
  docker-cursor

