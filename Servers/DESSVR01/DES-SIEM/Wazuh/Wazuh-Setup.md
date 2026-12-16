# Wazuh — Setup

Step-by-step setup for the [Wazuh](README.md) stack (manager + indexer + dashboard).

## Prerequisites

- Container runtime installed (Docker/Podman) with Compose v2.
- ≥ `<GB>` RAM available for the indexer (`INDEXER_HEAP_SIZE`, default `2g`).
- TLS certificates and credential files ready (see below).

## Certificates & credentials

The compose file mounts secrets and certs from `config/`. Before starting, ensure these exist:

```
config/root-ca/certs/root-ca.pem
config/wazuh_indexer/certs/{wazuh.indexer.pem,wazuh.indexer-key.pem,admin.pem,admin-key.pem}
config/wazuh_manager/certs/{wazuh.manager-remoted.pem,wazuh.manager-remoted-key.pem,wazuh.manager-apid.pem,wazuh.manager-apid-key.pem}
config/wazuh_dashboard/certs/{wazuh.dashboard.pem,wazuh.dashboard-key.pem}
config/credentials/{indexer.env,manager.env,dashboard.env}
```

The official `wazuh-certs-tool` (from the Wazuh docs) generates the cert tree. Keep `config/credentials/*.env` out of version control.

## Steps

1. **Generate/place certificates and credentials** under `config/` (see above).

2. **Set the indexer heap** (optional) via `INDEXER_HEAP_SIZE` (default `2g`):

   ```bash
   export INDEXER_HEAP_SIZE=2g
   ```

3. **Start the stack** — order is handled by healthchecks:

   ```bash
   cd Servers/DESSVR01/DES-SIEM/Wazuh
   podman compose up -d          # or: docker compose up -d
   ```

4. **Wait for health** (indexer → manager → dashboard) and open the dashboard at `https://<HOST>:443`.

5. **Enroll agents** — point agents at the manager on `1514` (data) / `1515` (enrollment).

## Ports opened

| Service | Port | Proto | Purpose |
|---------|------|-------|---------|
| wazuh.manager | `1514` | tcp | Agent data |
| wazuh.manager | `1515` | tcp | Agent enrollment |
| wazuh.manager | `1517` | tcp | Cluster |
| wazuh.manager | `55000` | tcp | REST API |
| wazuh.dashboard | `443` | tcp | Dashboard |
| wazuh.indexer | `9200` | tcp | Indexer (internal) |

## Verify

```bash
podman ps                              # all three containers healthy
podman logs single-node-wazuh.indexer | tail
curl -k https://localhost:9200         # indexer answers
```

## Next

- Add log sources: OPNsense syslog, Suricata logs.
- Add the indexer as a Grafana data source.
- Tune rules and agent groups.
