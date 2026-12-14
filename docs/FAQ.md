# FAQ

## What is Sherflow?
A small, self-hosted network behaviour analyser. It learns what each device normally does from your router's flow data and flags a device that leaves its own normal, touches a known-bad host, or starts checking in with a new host on a timer.

## How do I sign in locally?
Open `http://localhost:8840` and sign in as **admin** with `SHERFLOW_PASSWORD` from `.env`. The installers generate a random password on first install and keep an existing `.env` untouched. For manual Compose installs, set a strong password in `.env` before starting. The page is bound to `127.0.0.1` by default.

## What does it cost?
The closed beta is free and needs no payment details.

## What leaves my network?
Nothing, unless you connect a site to the portal. If you do, a summary is sent about every five minutes: device names and addresses (including DHCP history and MAC addresses), remote hosts, traffic totals, and alerts with their evidence and notes. **Raw flow records, settings and secrets are never sent.**
The optional AI triage sends a summary of an alert and the device's usual behaviour, never raw flows.

## What can the portal do to my site?
Mark an alert fine, suspicious or acknowledged, save a note, ask for an AI assessment, and start a live view. Deleting alerts and changing retention from the portal require `SHERFLOW_HUB_DELETE=1` in `.env`; this is off by default. It can change rules or block addresses only if you turn those on at the site. Anyone who gets into a customer's sign-in can do these things for that customer.

## Does it block anything?
No. Nothing is blocked automatically. If you set a block webhook, a button on an alert can ask your firewall to block an address.

## Which routers work?
Anything that exports NetFlow v5/v9, IPFIX or sFlow. See [Router setup](ROUTERS.md) for UniFi, Juniper and Cisco.

## How long until it alerts?
Threat-feed checks work from the first flow. Behaviour alerts begin once a device has about a week of history.

## Where is my data kept?
In a single database file in the Docker volume `sherflow-data` on your machine. `docker compose down -v` deletes it.

## How do I get access?
[Request beta access](https://sherflow.netoptimise.co.uk/#join). Requests are approved by hand.

## Can I delete alerts, and for how long are they kept?
Yes. On the Acknowledged and Marked fine tabs, delete one alert or tick several and delete them together, from the site, or from the portal if you enable `SHERFLOW_HUB_DELETE=1` in `.env` (off by default). On the Setup screen, "Keep acknowledged and fine alerts for N days" deletes closed alerts older than that, once a day (0 keeps them). Open and suspicious alerts are never removed automatically. Set `SHERFLOW_ALERT_DAYS` in `.env` for a default.

## Where do I delete a site?
In the portal, open **Manage sites** and press **Delete** twice. It removes the site's data from the hub and its key stops working. The collector on your machine keeps running until you stop it.
