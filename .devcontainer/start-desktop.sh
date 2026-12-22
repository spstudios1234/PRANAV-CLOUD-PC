#!/usr/bin/env bash
set -euo pipefail

export DISPLAY=:1

# Start a virtual X display if one is not already running.
if ! pgrep -f 'Xvfb :1' >/dev/null 2>&1; then
  Xvfb :1 -screen 0 1280x800x24 -ac >/tmp/xvfb.log 2>&1 &
fi

for i in $(seq 1 30); do
  if [ -S /tmp/.X11-unix/X1 ]; then break; fi
  sleep 1
done

if [ ! -S /tmp/.X11-unix/X1 ]; then
  echo "Xvfb did not start. Check /tmp/xvfb.log"
  exit 1
fi

# Start the XFCE session.
if ! pgrep -f 'xfce4-session' >/dev/null 2>&1; then
  ( dbus-launch --exit-with-session startxfce4 >/tmp/xfce.log 2>&1 ) &
fi

# Keep VNC bound to localhost; Codespaces forwards only the private noVNC port.
if ! pgrep -af 'x11vnc.*5901' >/dev/null 2>&1; then
  x11vnc -display :1 -localhost -forever -shared -rfbport 5901 -nopw >/tmp/x11vnc.log 2>&1 &
fi

if ! pgrep -af 'websockify.*6080' >/dev/null 2>&1; then
  websockify --web=/usr/share/novnc 6080 localhost:5901 >/tmp/novnc.log 2>&1 &
fi

echo "Linux desktop startup requested."
echo "Open Codespaces port 6080, then visit /vnc.html?autoconnect=true"
