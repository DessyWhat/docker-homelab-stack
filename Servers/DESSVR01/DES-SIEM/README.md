# DES-SIEM

The SIEM stack, run as containers on a VM on [`DESSVR01`](../README.md). It ingests logs from across the lab, stores them, and presents them in dashboards.

## Components

| Component | Directory | Published ports | Role |
|-----------|-----------|-----------------|------|
| Wazuh | [`Wazuh/`](Wazuh/README.md) | `443`, `1514`, `1515`, `1517`, `55000` | SIEM/EDR — manager, indexer, dashboard |
| Grafana | [`Grafana/`](Grafana/README.md) | `3000` | Dashboards & alerting |
| Prometheus | *not yet in repo* | `<PORT>` | Hardware & service metrics → Grafana |

## Data flow

```
OPNsense (DESROUTER01) ── syslog ─┐
Suricata IDS/IPS       ── logs   ─┼──► Wazuh (ingest → index) ──► Grafana
Wazuh agents (VMs)     ── agent  ─┘
Prometheus             ── metrics ────────────────────────────► Grafana
```

| Source | Transport | Port | Handled by |
|--------|-----------|------|------------|
| OPNsense (`DESROUTER01`) | Syslog | UDP `<PORT>` | Wazuh |
| Suricata IDS/IPS | Logs | `<PORT>` | Wazuh |
| Wazuh agents | Agent | TCP `1514` (+ `1515` enrollment) | Wazuh manager |
| Prometheus | Metrics | HTTP `<PORT>` | Grafana data source |

## Deploying

```bash
cd Wazuh    && podman compose up -d    # manager + indexer + dashboard
cd ../Grafana && podman compose up -d  # dashboards
```

Wazuh requires TLS certs and credential files under `Wazuh/config/` before it will start — see [Wazuh/README.md](Wazuh/README.md).

## Documentation

- [Wazuh](Wazuh/README.md) · [Wazuh setup](Wazuh/Wazuh-Setup.md)
- [Grafana](Grafana/README.md) · [Grafana setup](Grafana/Grafana-Setup.md)
- [Architecture / data flows](../../../docs/architecture.md) · [Network / ports](../../../docs/network.md)

## To be filled in

- [ ] Add the Prometheus compose + scrape config
- [ ] Confirm syslog/Suricata ingest ports and collector (if any)
- [ ] Grafana data sources (Wazuh indexer, Prometheus)
- [ ] VM sizing
