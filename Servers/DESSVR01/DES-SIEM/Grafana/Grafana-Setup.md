# Grafana — Setup

Step-by-step setup for the [Grafana](README.md) container.

## Prerequisites

- Container runtime installed (Docker/Podman).
- The SIEM (Wazuh) and/or Prometheus reachable from this host for data sources.

## Steps

1. **Set a real admin password** — edit `compose.yml` (or export via `.env`):

   ```yaml
   environment:
     - GF_SECURITY_ADMIN_USER=admin
     - GF_SECURITY_ADMIN_PASSWORD=<strong password>   # replace "changeme"
   ```

2. **Start the container**

   ```bash
   cd Servers/DESSVR01/DES-SIEM/Grafana
   podman compose up -d          # or: docker compose up -d
   ```

3. **Open Grafana** at `http://<HOST>:3000` and sign in.

4. **Add data sources** (Configuration → Data sources):
   - **Wazuh** indexer — `https://<SIEM_HOST>:9200` (read-only credentials)
   - **Prometheus** — `http://<PROM_HOST>:<PORT>`

5. **Import / create dashboards** for the SIEM and hardware metrics.

## Ports opened

| Port | Proto | Purpose |
|------|-------|---------|
| `3000` | tcp | Grafana web UI / API |

## Verify

```bash
podman ps
podman logs grafana | tail
curl -s http://localhost:3000/api/health
```

## Next

- Provision data sources and dashboards as code (`provisioning/`).
- Configure alert rules and notification channels.
