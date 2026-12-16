# DESROUTER01

Router and firewall for the homelab, running on a **Zotac Zbox** mini-PC. This is the network edge: routing, firewall, NAT, and DNS/DHCP.

It is also a **log source for the SIEM** — it forwards syslog to `DESSVR01` (the Wazuh/SIEM host).

## Hardware

| Item | Value |
|------|-------|
| Model | Zotac Zbox |
| OS | Router/firewall OS (OPNsense), `<VERSION>` |
| RAM | `<GB>` |
| Storage | `<GB>` |
| Interfaces | `<WAN>` / `<LAN>` (`<NIC_MODEL>`) |

## Role

- Default gateway and NAT for the LAN
- Stateful firewall
- DNS forwarder / DHCP (or delegated to Pi-hole — `<CONFIRM>`)
- Syslog source → SIEM (see [Data flow](#data-flow))

## Install / setup

This box runs a router OS rather than a container installer; there is no `Install.sh`. Provisioning steps:

1. Write the router OS image to internal storage (or install to the Zotac disk).
2. Assign WAN/LAN interfaces and the LAN gateway address.
3. Configure DHCP scope and DNS (`<DNS_SERVER>` — likely the Pi-hole host).
4. Configure firewall rules and any VLANs.
5. Configure **remote syslog** forwarding to the SIEM host.

## Open ports

| Port | Proto | Purpose | Exposure |
|------|-------|---------|----------|
| `80` | tcp | Web admin (HTTP → redirect) | LAN |
| `443` | tcp | Web admin (HTTPS) | LAN |
| `53` | tcp+udp | DNS | LAN |
| `67`/`68` | udp | DHCP | LAN |
| `514` | udp | **Outbound** syslog to SIEM | egress |
| `<PORT>` | `<PROTO>` | Suricata / IDS forwarding to SIEM | egress |

> Adjust to match the actual rule set. `<PLACEHOLDER>` for exact WAN port-forwarding rules.

## Data flow

```
DESROUTER01 (OPNsense) ── syslog, UDP <PORT> ──► DESSVR01 SIEM (Wazuh)
DESROUTER01 (OPNsense) ── Suricata logs ───────► DESSVR01 SIEM (Wazuh)
```

## To be filled in

- [ ] Exact hardware model / spec
- [ ] Interface list (WAN/LAN/VLAN)
- [ ] IP scheme and subnets
- [ ] VLAN IDs and purposes
- [ ] Firewall rule summary
- [ ] Syslog target port and format
