# Wazuh

The SIEM/EDR core: **Wazuh Manager**, **Wazuh Indexer** (OpenSearch), and **Wazuh Dashboard**, run via `compose.yml`.

> Source: [`compose.yml`](compose.yml) · Setup steps: [Wazuh-Setup.md](Wazuh-Setup.md)

## What it does

Wazuh collects, parses, enriches, indexes, and alerts on security telemetry. It is the destination for OPNsense syslog, Suricata IDS/IPS logs, and Wazuh agent events, and it is a data source for Grafana.

- `wazuh.manager` — `docker.io/wazuh/wazuh-manager:4.14.11` (agent intake, analysis, API)
- `wazuh.indexer` — `docker.io/wazuh/wazuh-indexer:4.14.11` (OpenSearch-based storage)
- `wazuh.dashboard` — `docker.io/wazuh/wazuh-dashboard:4.14.11` (web UI)

Startup order is enforced with healthchecks: manager waits on indexer; dashboard waits on both.

## Published ports

| Service | Port | Proto | Purpose |
|---------|------|-------|---------|
| wazuh.manager | `1514` | tcp | Agent connection (data) |
| wazuh.manager | `1515` | tcp | Agent enrollment |
| wazuh.manager | `1517` | tcp | Manager cluster |
| wazuh.manager | `55000` | tcp | Wazuh REST API |
| wazuh.dashboard | `443` | tcp | Dashboard (HTTPS) |
| wazuh.indexer | `9200` | tcp | Indexer API (internal) |

## Configuration / secrets

Wazuh needs **TLS certificates** and **credential files** mounted into the containers. Create them under `config/`:

| Path | Purpose |
|------|---------|
| `config/root-ca/certs/root-ca.pem` | Root CA (mounted into all three) |
| `config/wazuh_indexer/certs/*.pem` | Indexer node + admin certs |
| `config/wazuh_manager/certs/*.pem` | Manager remoted/apid certs |
| `config/wazuh_dashboard/certs/*.pem` | Dashboard certs |
| `config/credentials/indexer.env` | Indexer credentials (compose secret) |
| `config/credentials/manager.env` | Manager credentials (compose secret) |
| `config/credentials/dashboard.env` | Dashboard credentials (compose secret) |

Indexer heap size is configurable via `INDEXER_HEAP_SIZE` (default `2g`).

## Deploy

```bash
# generate/place certs + credential files under config/ first
podman compose up -d     # or: docker compose up -d
```

Then open the dashboard at `https://<HOST>:443`.

> **Port conflict:** the dashboard binds `443`, which collides with Nginx Proxy Manager and Pi-hole. Front the dashboard through the reverse proxy or move one of them.

## To be filled in

- [ ] Certificate generation method (script vs manual)
- [ ] Indexer heap size (`INDEXER_HEAP_SIZE`)
- [ ] Which agents / log sources are enrolled
- [ ] Agent groups and rules
