# Troubleshooting

Common issues and fixes. Add entries as they come up.

## Services

### Port already in use

Nginx Proxy Manager, Pi-hole, and Wazuh Dashboard all use `80`/`443`. If a container fails to start with `address already in use`:

```bash
sudo ss -ltnp | grep -E ':(80|443|53|3000)\b'
```

Stop whichever service owns the port, or move one behind Nginx Proxy Manager.

### Pi-hole / Twingate use the host network

Both run with `network_mode: host`, so they take host ports directly and cannot be reached by container name from other containers on a bridge network.

```bash
podman compose down && podman compose up -d   # (run in the service directory)
```

### Wazuh containers unhealthy

Check the dependency order — the manager waits on the indexer, and the dashboard waits on both:

```bash
podman compose logs -f wazuh.manager
podman compose logs -f wazuh.indexer
```

Confirm the TLS certs under `Wazuh/config/` exist and that `indexer.env`, `manager.env`, `dashboard.env` are present in `Wazuh/config/credentials/`.

## Runtime

### Podman vs Docker

`Install.sh` installs both and enables the Podman socket (mode `0660`, group `podman`). If `podman compose` is unavailable, install the compose provider or fall back to `docker compose`.

```bash
podman --version && podman compose version
```

### Permissions

The installer adds the user to the `podman` group; log out and back in (or `newgrp podman`) for it to take effect.

## Placeholders to verify

- `<SIEM_IP>` — reachable for log ingestion?
- Firewall rules on `DESROUTER01` allow the ingest ports?
- DNS still resolving through Pi-hole during restarts?
