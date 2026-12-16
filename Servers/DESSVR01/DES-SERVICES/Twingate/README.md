# Twingate Connector

Zero-trust network access connector, run via `compose.yml` on the **host network**.

> Source: [`compose.yml`](compose.yml) · Env template: [`env.example`](env.example) · Setup steps: [Twingate-Setup.md](Twingate-Setup.md)

## What it does

The Twingate connector makes lab services privately reachable to authorized remote users without exposing them to the internet. It dials **out** to the Twingate network, so it needs no inbound ports.

- Image: `docker.io/twingate/connector:latest`
- Container name: `twingate-connector`
- Restart policy: `always`
- Network: `network_mode: host`
- Sysctl: `net.ipv4.ping_group_range = "0 2147483647"`

## Published ports

**None.** The connector is outbound-only — there are no inbound host ports to open.

## Configuration / secrets

Set in a local `.env` (copy from [`env.example`](env.example)):

| Variable | Purpose |
|----------|---------|
| `TWINGATE_NETWORK` | Twingate network name |
| `TWINGATE_ACCESS_TOKEN` | Connector access token |
| `TWINGATE_REFRESH_TOKEN` | Connector refresh token |

Other compose settings:

- `TWINGATE_LOG_ANALYTICS=v3`, `TWINGATE_LOG_LEVEL=7`
- `TWINGATE_DNS=8.8.8.8`

## Deploy

```bash
cp env.example .env      # then edit .env with real tokens
podman compose up -d     # or: docker compose up -d
```

Verify the connector shows as healthy in the Twingate admin console.

## To be filled in

- [ ] Which resources (hosts/CIDRs) the connector exposes
- [ ] Which user groups get access
