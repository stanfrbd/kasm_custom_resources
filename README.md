# kasm_custom_resources

Custom Kasm Workspaces image for Kali Rolling, based on the Kasm 1.19 core image.

## Build

```bash
docker build -t kali-custom:1.19.0-beta -f docker-custom-kali .
```

The image built from this revision is approximately 13.72 GB. It is based on
`kasmweb/core-kali-rolling:1.19.0-rolling-daily`, matching the Kasm Workspaces
1.19 deployment. Keep the explicit tag in the Kasm Workspace configuration;
Kasm does not implicitly select `latest`.

## Included

- Burp Suite (the only Kali security tool bundle retained)
- Firefox, Chromium, Tor Browser and Tor service
- Telegram Desktop and Discord
- Surfshark OpenVPN profiles and OpenVPN client
- Hermes Agent and OpenAI Codex CLI, each with a desktop shortcut that opens a terminal

The Kali `kali-tools-top10` and extra Kali packages (Autopsy, Cutycapt,
DirBuster, Faraday, Guymager, Legion, Ophcrack and SQLiteBrowser) are no longer
installed. Visual Studio Code, Claude Code and LibreOffice have also been removed.

ArtCraft's WordCraft and GridCraft are not installed yet. Their current standalone Linux
AppImages total about 216 MB to download (WordCraft 0.20.1: 155.6 MB; GridCraft 0.20.0:
60.1 MB), versus at least 336 MB of LibreOffice files in the prior image, before counting
dependencies. The upstream projects still label WordCraft “in development” and GridCraft
“alpha”; test them on copies of important DOCX/XLSX files before using them as replacements.

## Agent credentials and first use

Do not bake API keys or OAuth credentials into the Docker image. In Kasm Admin,
edit the Kali Workspace and set this in **Docker Run Config Override (JSON)**:

```json
{
  "environment": {
    "DEEPSEEK_API_KEY": "<your DeepSeek API key>"
  }
}
```

Keep the real key out of Git and restrict access to Workspace administration.
Hermes launches with provider `deepseek` and model `deepseek-flash`; the launcher reapplies both settings at every start so a saved profile cannot silently select another provider/model. The API key remains runtime-only. Codex requires its
own sign-in on first use. Use Kasm persistent profiles/storage mapping if agent
settings, sessions or authentication must survive between sessions.

## Surfshark

The Workspace still needs the required network capability and `/dev/net/tun`
configuration for VPN operation. Configure Surfshark credentials through the
Kasm Workspace's secure runtime configuration; do not put credentials in this
repository or image layers.

## Terminal custom workspace

Build with `docker build -t terminal-custom:beta -f docker-custom-terminal .`. This Kasm terminal image includes Hermes Agent and OpenAI Codex CLI in `/home/kasm-user/.local/bin` and exposes them on `PATH`. It intentionally adds no desktop launchers; run `hermes` or `codex` from a terminal. API/OAuth credentials are supplied at runtime and are not baked into the image.
