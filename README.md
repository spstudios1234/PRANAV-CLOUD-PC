# PRANAV CLOUD PC

A browser-accessible XFCE Linux desktop for GitHub Codespaces.

## GitHub connection

This Codespace is created from this GitHub repository. Use Git to save changes:

```bash
git status
git add .
git commit -m "Save Cloud PC changes"
git push
```

## Supabase connection

This repository is configured for the existing Supabase project `lost-world-project-zero`.

1. Open the Codespace terminal.
2. Pull the latest repository setup:

   ```bash
   git pull
   ```

3. Run the connection helper:

   ```bash
   bash scripts/connect-supabase.sh
   ```

4. When Supabase CLI asks, paste a Supabase **personal access token** created in your Supabase account settings. Do not paste that token into chat or save it in this repository.
5. The script links the CLI to the configured project.

For app development, copy `.env.example` to `.env` and add the project's publishable key. Never put a `service_role` key or secret key in browser code or GitHub. The `.env` file is ignored by Git.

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
- Supabase stores app data; it does not keep the Codespace running.
- GitHub Codespaces has included usage limits; it is not a guaranteed free-forever cloud PC.
- Your Android tablet's Chrome can be used to view the desktop; a browser inside the remote desktop is optional.
- Never commit passwords, access tokens, or secret API keys.
