# Changelog

All notable changes to the installers, Compose file and image are listed here, newest first.

## 2026-12-14 (later)
- Alerts can be deleted (one or many) and acknowledged or marked fine in bulk; closed alerts can be kept for a set number of days per site.
- Acknowledged and fine alerts no longer count towards a device's risk score.
- Host groups can be marked **Internal network** or **Trusted external hosts**, with presets for public DNS resolvers, home networks and VPNs.
- The web page is bound to this machine only by default, so nobody else on the network can reach the first-run password page.
- Portal: add and delete sites, install snippets for each system, and sign out.

## 2026-12-14
- First public beta image: `ghcr.io/sherflow/sherflow` for linux/amd64 and linux/arm64.
- Installers for Linux, macOS and Windows, and a Docker Compose file.
- Documentation: router setup for UniFi, Juniper and Cisco, troubleshooting and FAQ.
