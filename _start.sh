dbus-launch

antigravity --no-sandbox /project ||
cursor --no-sandbox \
  --enable-features=UseOzonePlatform \
  --ozone-platform=wayland \
  --enable-wayland-ime \
  --verbose\
  /project ||
konsole -e "bash -c 'echo The wayland integration works, but the install of cursor/antigravity is broken. Try to run it here and fix the _start.sh if it works && bash'"

# /usr/bin/bash
