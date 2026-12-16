# Architecture

Topology and data-flow reference for the homelab. The diagram in the root [README](../README.md#architecture) is the quick view; this page expands it.

## Physical / logical layout

| Layer | Components |
|-------|------------|
| **Edge** | `DESROUTER01` — Zotac Zbox running the router/firewall OS (OPNsense) |
| **Virtualization** | Proxmox VE cluster on the Lenovo ThinkCentre M710q nodes (`DESSVR01`–`DESSVR03`) |
| **SIEM** | Wazuh (manager + indexer + dashboard) on `DESSVR01` (DES-SIEM) |
| **Visualization** | Grafana (+ Prometheus) on `DESSVR01` (DES-SIEM) |
| **Supporting services** | LLDAP, Nginx Proxy Manager, Pi-hole, Twingate on `DESSVR01` (DES-SERVICES) |
| **Agents** | Hermes controller + worker agents on `DESSVR03` |
| **Test** | Mac mini (2012) — VM image deploys and patch rehearsals |

## Data flows

```
OPNsense (DESROUTER01) ── syslog ──► SIEM (Wazuh) ──► Grafana
Suricata IDS/IPS       ── logs   ──► SIEM (Wazuh) ──► Grafana
Wazuh agents (VMs)     ── agent  ──► SIEM (Wazuh) ──► Grafana
Prometheus             ── metrics ─────────────────► Grafana
```

| # | Source | Sink | Transport | Notes |
|---|--------|------|-----------|-------|
| 1 | OPNsense (`DESROUTER01`) | SIEM | Syslog, UDP `<PORT>` | Firewall / router events |
| 2 | Suricata IDS/IPS | SIEM | Logs, `<PORT>` | Network IDS/IPS events (EVE) |
| 3 | Wazuh agents | SIEM | Agent, TCP `1514` | Endpoint / VM telemetry |
| 4 | SIEM | Grafana | Data source, `<PORT>` | Wazuh and log dashboards |
| 5 | Prometheus | Grafana | Metrics, HTTP `<PORT>` | Hardware & service metrics |

> **TODO:** confirm the exact syslog and Suricata ingest ports, and whether log ingestion lands in the Wazuh indexer directly or via a collector (e.g. syslog-ng / Logstash).

## Component roles

- **Wazuh** — SIEM/EDR. Manager receives agent traffic (`1514/1515`) and API calls (`55000`); the indexer stores alerts; the dashboard (`443`) is the analyst UI.
- **Grafana** (`3000`) — dashboards and alerting; reads from the SIEM and Prometheus.
- **Prometheus** (`<PORT>`) — scrapes hardware and service metrics and feeds Grafana.
- **Nginx Proxy Manager** (`80/81/443`) — TLS termination / reverse proxy for the web UIs.
- **Pi-hole** (`53`, `80`, `443`) — DNS sinkhole (and optionally DHCP); runs on the host network.
- **LLDAP** (`6360`, `17170`) — lightweight LDAP directory + web UI.
- **Twingate connector** — outbound-only zero-trust access; publishes no host ports.
