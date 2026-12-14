# Changelog

All notable changes to the installers, Compose file and image are listed here, newest first.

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
