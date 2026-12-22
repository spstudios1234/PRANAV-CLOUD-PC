# PRANAV CLOUD PC

A browser-accessible XFCE Linux desktop for GitHub Codespaces.

## Start the desktop

1. Open this repository in GitHub.
2. Create a new Codespace on the `main` branch, or rebuild the existing Codespace so it reads the new `.devcontainer/devcontainer.json`.
3. Wait for the first setup to finish. It installs XFCE, Xvfb, x11vnc, noVNC and websockify.
4. The desktop startup script runs whenever the Codespace starts.
5. Open the **PORTS** tab, find port **6080**, keep it **Private**, and open it.
6. Visit `/vnc.html?autoconnect=true` on that forwarded address.

The VNC server listens on localhost only. Do not change port 6080 to Public.

## Notes

- This is Ubuntu Linux, not Windows.
- The desktop exists only while the Codespace is running.
- GitHub Codespaces has included usage limits; it is not a guaranteed free-forever cloud PC.
- Your Android tablet's Chrome can be used to view the desktop; a browser inside the remote desktop is optional.
- Do not store passwords or API keys in this public repository.
