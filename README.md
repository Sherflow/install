<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/logo-reversed.svg">
  <img src="assets/logo-colour.svg" alt="Sherflow" width="340">
</picture>

### Catch the odd device.

Sherflow learns what each device on your network normally does from your router's flow data,<br>and tells you when one stops behaving like itself.

[![Closed beta](https://img.shields.io/badge/status-closed%20beta-4a8ad6?style=flat-square)](https://sherflow.netoptimise.co.uk/#join)
[![Image](https://img.shields.io/badge/image-ghcr.io%2Fsherflow%2Fsherflow-171719?style=flat-square&logo=docker&logoColor=white)](https://github.com/orgs/Sherflow/packages)
![Platforms](https://img.shields.io/badge/linux%20%C2%B7%20macOS%20%C2%B7%20windows-amd64%20%C2%B7%20arm64-171719?style=flat-square)

[**Request access**](https://sherflow.netoptimise.co.uk/#join) &nbsp;·&nbsp; [Live demo](https://sherflow.netoptimise.co.uk/demo/) &nbsp;·&nbsp; [Install](#install) &nbsp;·&nbsp; [Docs](docs/) &nbsp;·&nbsp; [Support](SUPPORT.md)

<br>

<img src="assets/screen-alerts.jpg" alt="Sherflow alert list with the evidence for one alert" width="860">

</div>

## What it does

- **Learns each device on its own.** It compares a device only with itself, hour by hour, so a quiet printer and a busy server are each judged by their own normal.
- **Flags the change, not the noise.** Unusual upload or download, a sudden sweep of hosts, new ports, or a device that starts checking in with a new host on a timer.
- **Checks known-bad hosts.** Eleven free threat feeds are built in, with no keys to set up.
- **Explains the worst alerts.** Optional AI triage turns an alert and the device's usual behaviour into plain words. It never receives raw flows.
- **Works with your router.** Anything that exports NetFlow v5/v9, IPFIX or sFlow: UniFi, Juniper, Cisco and others. Setup screens have copy-paste settings.
- **One container.** It collects, stores and serves the web page. Nothing else to run.

## Install

You need [Docker](https://docs.docker.com/get-docker/) (Docker Desktop on macOS and Windows) on a machine your router can reach.

<table>
<tr><th width="190">Linux and macOS</th><td>

```sh
curl -fsSL https://raw.githubusercontent.com/Sherflow/install/main/install.sh | sh
```

</td></tr>
<tr><th>Windows (PowerShell)</th><td>

```powershell
irm https://raw.githubusercontent.com/Sherflow/install/main/install.ps1 | iex
```

</td></tr>
<tr><th>Docker Compose</th><td>

```sh
git clone https://github.com/Sherflow/install.git sherflow && cd sherflow
cp .env.example .env
chmod 600 .env
# Set SHERFLOW_PASSWORD in .env before starting.
docker compose up -d
```

</td></tr>
</table>

> [!TIP]
> Prefer to read a script before running it? Download it, open it, then run it. Each is short, and running it again is safe: it keeps your `.env` and updates the rest.

## After it starts

1. **Open** `http://localhost:8840` and sign in as **admin** with `SHERFLOW_PASSWORD` from `.env`. The installers generate this password on first install; for manual Compose installs, set it in `.env` before starting.
2. **Point your router** at this machine on **UDP 2055**. Step-by-step settings for [UniFi, Juniper and Cisco](docs/ROUTERS.md).
3. **Wait a minute.** Devices appear, and each learns its own normal over about a week before behaviour alerts begin. Threat-feed checks run from the first flow.

<div align="center">
<img src="assets/screen-devices.jpg" alt="Devices, each with a risk score" width="420">
&nbsp;
<img src="assets/screen-device.jpg" alt="One device against its own usual behaviour" width="420">
</div>

## See it from anywhere

Approved beta testers can sign in at **[sherflow.netoptimise.co.uk/hub](https://sherflow.netoptimise.co.uk/hub)**, add a site, and get a key for the `.env` file (the hub address is built in):

```
SHERFLOW_HUB_KEY=...your key, shown once...
```

The hub receives summaries only: device names and addresses, traffic totals and alerts with their evidence. Raw flow records, settings and secrets never leave your site. See the [FAQ](docs/FAQ.md).

### Opening the web page to your network

By default the page answers only on the machine itself. To reach it from another computer, **sign in as admin with the password in `.env` first**, then change the line `127.0.0.1:8840:8840` in `docker-compose.yml` to `8840:8840` and run `docker compose up -d`. Put it behind HTTPS if it leaves a trusted network.

## Update, stop, remove

```sh
cd ~/sherflow
docker compose pull && docker compose up -d     # update
docker compose down                             # stop
docker compose down -v                          # stop and delete the collected data
```

## Ports

| Port | Use |
|---|---|
| `8840/tcp` | Web page. Bound to **this machine only** (`127.0.0.1`), so nobody else on your network can reach the sign-in page. |
| `2055/udp` | NetFlow v5/v9 and IPFIX from your router |
| `4739/udp` | IPFIX |
| `6343/udp` | sFlow |

## Docs

| | |
|---|---|
| [Router setup](docs/ROUTERS.md) | UniFi, Juniper and Cisco, ready to paste |
| [Troubleshooting](docs/TROUBLESHOOTING.md) | No flows, no devices, wrong counts |
| [FAQ](docs/FAQ.md) | What leaves your network, what it costs, what it does not do |
| [Changelog](CHANGELOG.md) | What changed in each release |

## Support and security

Questions and bugs: [open an issue](https://github.com/Sherflow/install/issues/new/choose). See [SUPPORT.md](SUPPORT.md). To report a security problem privately, see [SECURITY.md](SECURITY.md).

<div align="center">
<br>
<img src="assets/symbol.svg" alt="" width="40">
<br>
<sub>Sherflow is made by <a href="https://sherflow.netoptimise.co.uk">NetOptimise</a>. Terms: <a href="LICENSE">LICENSE</a>.</sub>
</div>
