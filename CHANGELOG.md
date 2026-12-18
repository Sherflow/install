# Changelog

All notable changes to the installers, Compose file and image are listed here, newest first.

## 2026-12-18 (0.0.13)
- Fix the cloud CVE detail view: when scan uploads are enabled, the collector includes short Zero Wire summaries in its next upload. It caches successful lookups for a week. The cloud still links to the full Zero Wire page.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-18 (0.0.12)
- Domain popularity is labelled plainly, and Flows can show only traffic to domains in Cloudflare's global top 10 or top 100. A smaller number means more popular, not more dangerous.
- Scanned CVEs can show a short Zero Wire description, CISA known-exploited status and fix availability when opened (needs `CF_API_TOKEN`). This does not change scan matches or alerts.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-18 (0.0.11)
- Load the saved network table before serving, so the Network column is filled from the first request after a restart.
- Run Radar lookups after the network table loads and check the busiest networks first, so categories appear sooner.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-18 (0.0.10)
- Reverse DNS for the hosts your devices talk to, with Cloudflare Radar's popularity rank and category for each hostname's domain (rank needs `CF_API_TOKEN`). A name is shown only if it resolves back to the same address, so a host cannot claim to be a big site. Names are re-checked daily, ranks weekly, and hostnames are never sent to the AI.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-18 (0.0.9)
- Overview: "Connection checks" and "Worth a look" now sit directly under the key figures. Each check shows Up or Down, a small latency line and the average and loss; each finding has a tag for its kind. Same layout in the cloud portal.
- Radar categories and ratings store only a sanitised category, never the free-text network name.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-18 (0.0.8)
- Cloudflare Radar (uses `CF_API_TOKEN`, the same one as Workers AI; nothing changes without it): prefixes hijacked on the internet in the last week become a threat feed, and each network gets its Radar name and category (for example hosting or ISP) on address lines.
- IP rating: every address that matches a threat feed gets a 0 to 100 rating (the worst feed, plus 5 for each extra one). Shown on the address page and in Flows.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-18 (0.0.7)
- Connection checks: set `SHERFLOW_PROBES` (for example `gw=tcp:192.168.1.1:53,web=http:https://example.com`) and the collector times each target once a minute. Overview shows the latest time, average and loss. In the cloud portal only the target's name goes up, not its address.
- "Worth a look" on Overview: devices that moved three times their usual day, contacted many new hosts, or appeared for the first time, compared with their own week. Also shown in the cloud portal.
- Flows: save a set of filters as a named view. On the cloud portal views are kept in your browser only.
- Emailed report: set `SHERFLOW_REPORT=daily` or `weekly` (needs the SMTP settings). It is sent from the collector, at 07:00 UTC unless `SHERFLOW_REPORT_HOUR` says otherwise. Nothing changes unless you set these.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-18 (0.0.6)
- The retired SSLBL feed is removed: 10 free threat lists remain.
- Suggested rules: Sherflow proposes rules per device from its learned behaviour; you accept each one yourself.
- Analyze: ask a question and get an answer from three fixed read-only queries.
- Light mode, with a toggle that is remembered.
- Cloud portal: flow search works, address pages and collector stats are shown, and one site can have several collectors, shown as one merged view.
- Main page text now says what Sherflow does.
- Optional CVE confirmation scanner (off by default, `docker-compose.scanner.yml` in the Sherflow source). The scanner image is not published and has not been tested in Docker, so do not rely on it yet.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-17 (0.0.5)
**Read before updating: this version scans your network by default.** After the update, Sherflow runs nmap against every internal device seen in the last 24 hours, one at a time, then weekly, and sends the software names and versions it finds to vulners.com. Only scan networks you have permission to scan; some printers, IoT and industrial devices react badly. To keep scans manual, add `SHERFLOW_SCAN_AUTO=off` to `.env` before updating (`SHERFLOW_SCAN=off` turns scanning off completely).

- Device page: CVEs that possibly affect a device, matched by version number only. A match may already be patched, and no match does not mean safe.
- Overview: actively exploited CVEs from CISA for Juniper, Cisco and Ubiquiti (`SHERFLOW_CVE_VENDORS`).
- Optional link to your own self-hosted Web Check for remote hosts (`SHERFLOW_WEBCHECK_URL`).
- Setup: a panel showing what leaves your network.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-17 (0.0.4)
- The collector logs the local page and portal addresses when it starts (see `docker compose logs`).
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-17 (0.0.3)
Security fixes for sign-in, upgrade from 0.0.2:
- The guess limit now also covers Basic authentication, cannot be passed by sending guesses in parallel, and is no longer reset by signing in to another account.
- Password checks no longer stall the rest of the app.
- A session started while a password or role was changing now ends with that change.
- Update with `docker compose pull && docker compose up -d`.

## 2026-12-17 (0.0.2)
- Local accounts: add users with the admin, operator or viewer role, and change your own password on the Account screen.
- On upgrade, your current admin password becomes the `admin` account's password. After that, editing `SHERFLOW_PASSWORD` in `.env` no longer changes it: use the Account screen. To recover a lost password, stop the collector and run `docker compose run --rm sherflow --reset-admin-password`.
- Network map: who talks to whom, with alerts on each device. It appears in the portal once a site runs this version.

## 2026-12-14 (collector update)
- `SHERFLOW_` replaces the `DW_` environment variable prefix. Existing installs must rename these variables in `.env`; otherwise the collector refuses to start and names the old variables.
- The container is now named `sherflow-collector` and uses `ghcr.io/sherflow/sherflow:latest`.
- Installers generate a random 16-character admin password in an owner-only `.env` on first install and keep existing `.env` files untouched. Sign in as admin with the password in `.env`.
- The hub address is built in; only `SHERFLOW_HUB_KEY` is needed to connect to the portal.
- Optional `SHERFLOW_HUB_DELETE=1` lets the cloud portal delete alerts and change retention; off by default.

## 2026-12-14 (later)
- Alerts can be deleted (one or many) and acknowledged or marked fine in bulk; closed alerts can be kept for a set number of days per site.
- Acknowledged and fine alerts no longer count towards a device's risk score.
- Host groups can be marked **Internal network** or **Trusted external hosts**, with presets for public DNS resolvers, home networks and VPNs.
- The web page is bound to this machine only by default, so nobody else on the network can reach the sign-in page.
- Portal: add and delete sites, install snippets for each system, and sign out.

## 2026-12-14
- First public beta image: `ghcr.io/sherflow/sherflow` for linux/amd64 and linux/arm64.
- Installers for Linux, macOS and Windows, and a Docker Compose file.
- Documentation: router setup for UniFi, Juniper and Cisco, troubleshooting and FAQ.
