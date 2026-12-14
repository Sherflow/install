# Router setup

Send flows from the device that sees your devices' traffic to the internet, to the machine running Sherflow.
Replace `<COLLECTOR-IP>` with that machine's address on your network. Use **active timeout 60 s** and **inactive timeout 15 s**.

> [!IMPORTANT]
> Export from **one point per network segment**, on the LAN-facing side (before NAT). If two devices see the same traffic, volumes are counted twice.
> Allow **UDP 2055** (and 4739 for IPFIX, 6343 for sFlow) from the router to the Sherflow machine, including its firewall.

## UniFi

UniFi Network 8.5 or later with gateway firmware 4.1 or later. UniFi samples traffic, and Sherflow scales volumes back up by the sampling rate it reports.

1. **Settings → CyberSecure → Traffic Logging**
2. Turn on **NetFlow (IPFIX)**, version 10, and set **Flow Logging** to **All Traffic**
3. Server: `<COLLECTOR-IP>` Port: `2055`
4. Apply. Flows appear in Sherflow within about a minute.

## Juniper SRX / MX (Junos)

Replace the interface with your LAN-facing one. On MX, also bind the instance: `set chassis fpc 0 sampling-instance dw`.

```
set services flow-monitoring version-ipfix template dw-v4 ipv4-template
set services flow-monitoring version-ipfix template dw-v4 flow-active-timeout 60
set services flow-monitoring version-ipfix template dw-v4 flow-inactive-timeout 15
set services flow-monitoring version-ipfix template dw-v4 template-refresh-rate seconds 60
set forwarding-options sampling instance dw input rate 1
set forwarding-options sampling instance dw family inet output flow-server <COLLECTOR-IP> port 2055
set forwarding-options sampling instance dw family inet output flow-server <COLLECTOR-IP> version-ipfix template dw-v4
set forwarding-options sampling instance dw family inet output inline-jflow source-address <router-ip>
set interfaces ge-0/0/1 unit 0 family inet sampling input
set interfaces ge-0/0/1 unit 0 family inet sampling output
commit
```

## Cisco IOS-XE (Flexible NetFlow)

Cisco's default active timeout is 30 minutes. 60 seconds keeps long sessions from landing in one lump.

```
flow record DW-RECORD
 match ipv4 protocol
 match ipv4 source address
 match ipv4 destination address
 match transport source-port
 match transport destination-port
 collect counter bytes long
 collect counter packets long
 collect timestamp absolute first
 collect timestamp absolute last
!
flow exporter DW-EXPORT
 destination <COLLECTOR-IP>
 transport udp 2055
 export-protocol netflow-v9
!
flow monitor DW-MONITOR
 record DW-RECORD
 exporter DW-EXPORT
 cache timeout active 60
 cache timeout inactive 15
!
interface GigabitEthernet0/0/1
 ip flow monitor DW-MONITOR input
 ip flow monitor DW-MONITOR output
```

> [!NOTE]
> Syntax varies by platform and release. Check it against your device before pasting into production.

## Other vendors

Anything that exports NetFlow v5, v9, IPFIX or sFlow works. Point it at `<COLLECTOR-IP>` on UDP 2055 (sFlow: 6343), with the timeouts above.
If yours is missing and you get it working, [tell us](https://github.com/Sherflow/install/issues/new/choose) and we will add it.
