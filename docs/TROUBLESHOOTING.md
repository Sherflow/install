# Troubleshooting

First look at what Sherflow is doing:

```sh
cd ~/sherflow
docker compose ps
docker compose logs -f sherflow
```

## No flows arrive ("Waiting for the first flow")

1. **Firewall.** UDP 2055 (and 4739, 6343 if you use them) must be open from the router to this machine. On Windows, allow it in Windows Firewall.
2. **Wrong address.** The router must send to this machine's LAN address, not `localhost`.
3. **Router not exporting.** Check the router's flow settings against [Router setup](ROUTERS.md), and that the interface you chose actually carries traffic.
4. **Docker Desktop (macOS and Windows).** It publishes the ports, but the router still has to reach the computer. A laptop on Wi-Fi that changes address is a poor collector. Linux is the easiest place to run it long term.

## Flows arrive but there are no devices

Sherflow counts an address as a device only if it is inside the **internal ranges**. A notice on the Setup screen says so when most flows match none.
Export from the LAN-facing interface (before NAT), or set `SHERFLOW_INTERNAL` in `.env`, then run `docker compose up -d`.

## The web page does not open from another computer

On purpose: it is bound to `127.0.0.1` by default so only this machine can reach the sign-in page. See *Opening the web page to your network* in the README.

## Strange addresses show up as devices

By default every private range counts as internal, including `10.0.0.0/8`. If your network is only `192.168.x.x`, set `SHERFLOW_INTERNAL=192.168.0.0/16` in `.env` and restart.

## Numbers look doubled

Two exporters are seeing the same traffic, for example a core switch and the firewall. Export from one point per segment.

## The site does not appear in the portal

- Check `SHERFLOW_HUB_KEY` in `.env`, and run `docker compose up -d` after changing it.
- A site uploads every five minutes, so allow a little time. Open `docker compose logs sherflow` to see upload errors.
- A **401** means the key is wrong, or the site was deleted in the portal. Add the site again and use the new key.

## Forgot the password

Find `SHERFLOW_PASSWORD` in `.env` and sign in as **admin**. The installers generate it on first install. To reset it, set `SHERFLOW_PASSWORD` to a new strong value in `.env`, then run `docker compose up -d`.

## Still stuck

[Open an issue](https://github.com/Sherflow/install/issues/new/choose) with what you see, your platform, and the last lines of `docker compose logs sherflow`. Remove any keys first.
