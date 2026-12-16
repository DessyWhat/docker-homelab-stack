# Pi-hole

Network-wide DNS sinkhole (and optional DHCP), run via `compose.yml` on the **host network**.

> Source: [`compose.yml`](compose.yml) · Env template: [`env.exmple`](env.exmple) · Setup steps: [Pi-Setup.md](Pi-Setup.md)

## What it does

Pi-hole blocks ads/trackers at the DNS level for the whole LAN and provides a web dashboard for query stats and allow/deny lists.

- Image: `docker.io/pihole/pihole:latest`
- Container name: `pihole`
- Network: `network_mode: host` (shares the host network stack)
- Data volume: `./etc-pihole` → `/etc/pihole`

## Published ports

Because Pi-hole uses the **host network**, these are host ports (not Docker-published mappings):

| Port | Proto | Purpose |
|------|-------|---------|
| `53` | tcp | DNS |
| `53` | udp | DNS |
| `80` | tcp | Web UI (HTTP) |
| `443` | tcp | Web UI (HTTPS) |

## Configuration / secrets

Set in a local `.env` (copy from [`env.exmple`](env.exmple) — note the filename typo):

| Variable | Purpose |
|----------|---------|
| `PIHOLE_PASSWORD` | Web UI admin password (`FTLCONF_webserver_api_password`) |

Other compose settings:

- `TZ` — timezone (shipped as `America/Kentucky/Louisville`)
- `FTLCONF_dns_listeningMode: 'ALL'` — required on the default bridge
- Capabilities added: `NET_ADMIN` (needed for DHCP), `SYS_TIME` (NTP), `SYS_NICE`

## Deploy

```bash
cp env.exmple .env       # then edit .env
podman compose up -d     # or: docker compose up -d --network host
```

Then open `http://<HOST>/admin`.

> **Port conflict:** Pi-hole takes `80`/`443`; if Nginx Proxy Manager is also deployed, put Pi-hole behind it or move one of them.

## To be filled in

- [ ] Whether Pi-hole also serves DHCP
- [ ] Upstream DNS resolvers
- [ ] Blocklists / allowed groups
