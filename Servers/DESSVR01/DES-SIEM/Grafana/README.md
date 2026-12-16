# Grafana

Visualization and alerting layer, run via `compose.yml`.

> Source: [`compose.yml`](compose.yml) · Setup steps: [Grafana-Setup.md](Grafana-Setup.md)

## What it does

Grafana renders dashboards and fires alerts. In this lab it is the single pane of glass that reads from:

- the **SIEM** (Wazuh / log data) — see [../Wazuh/](../Wazuh/README.md), and
- **Prometheus** (hardware and service metrics).

- Image: `docker.io/grafana/grafana:latest`
- Container name: `grafana`
- Restart policy: `unless-stopped`
- Data volume: `grafana_data` → `/var/lib/grafana`

## Published ports

| Port | Proto | Purpose |
|------|-------|---------|
| `3000` | tcp | Grafana web UI / API |

## Configuration

Set in `compose.yml` (or override with a `.env`):

| Variable | Value | Purpose |
|----------|-------|---------|
| `GF_SECURITY_ADMIN_USER` | `admin` | Admin username |
| `GF_SECURITY_ADMIN_PASSWORD` | `changeme` ⚠️ | Admin password — **change this** |
| `GF_USERS_ALLOW_SIGN_UP` | `false` | Disable self-signup |

> **Security:** the shipped password `changeme` is a placeholder. Change it before exposing port `3000` beyond loopback.

## Deploy

```bash
podman compose up -d     # or: docker compose up -d
```

Then open `http://<HOST>:3000` (default `admin` / `changeme`).

## To be filled in

- [ ] Data sources: Wazuh indexer URL + credentials, Prometheus URL
- [ ] Provisioned dashboards
- [ ] Alert rules and notification channels
