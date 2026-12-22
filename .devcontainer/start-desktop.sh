#!/usr/bin/env bash
set -euo pipefail

export DISPLAY=:1

# Prepare X11 socket directory and remove stale socket only when Xvfb is absent.
sudo mkdir -p /tmp/.X11-unix
sudo chmod 1777 /tmp/.X11-unix

if ! pgrep -x Xvfb >/dev/null 2>&1; then
  sudo rm -f /tmp/.X1-lock /tmp/.X11-unix/X1
  nohup Xvfb :1 -screen 0 1280x800x24 -ac >/tmp/xvfb.log 2>&1 </dev/null &
fi

for i in $(seq 1 30); do
  if [ -S /tmp/.X11-unix/X1 ]; then break; fi
  sleep 1
done

if [ ! -S /tmp/.X11-unix/X1 ]; then
  echo "ERROR: Xvfb did not start. Log:"
  tail -40 /tmp/xvfb.log || true
  exit 1
fi

if ! pgrep -x xfce4-session >/dev/null 2>&1; then
  nohup dbus-launch --exit-with-session startxfce4 >/tmp/xfce.log 2>&1 </dev/null &
fi

if ! pgrep -x x11vnc >/dev/null 2>&1; then
  nohup x11vnc -display :1 -localhost -forever -shared -rfbport 5901 -nopw >/tmp/x11vnc.log 2>&1 </dev/null &
fi

if ! pgrep -x websockify >/dev/null 2>&1; then
  nohup websockify --web=/usr/share/novnc 6080 localhost:5901 >/tmp/novnc.log 2>&1 </dev/null &
fi

sleep 2
echo "Desktop startup attempted."
echo "Check services with: pgrep -a Xvfb; pgrep -a xfce4-session; pgrep -a x11vnc; pgrep -a websockify"
