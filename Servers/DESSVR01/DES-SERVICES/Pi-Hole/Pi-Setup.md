# Pi-hole — Setup

Step-by-step setup for the [Pi-hole](README.md) container (host network).

## Prerequisites

- Container runtime installed — run [`../Install.sh`](../Install.sh) once per VM.
- Ports `53` (tcp+udp), `80`, `443` free on the host.
- The host is reachable from clients as a DNS server.

## Steps

1. **Create the environment file** (note the template filename typo):

   ```bash
   cd Servers/DESSVR01/DES-SERVICES/Pi-Hole
   cp env.exmple .env
   ```

2. **Edit `.env`** and set the admin password:

   ```ini
   PIHOLE_PASSWORD="<strong password>"
   ```

3. **(Optional) set the timezone** in `compose.yml` (`TZ`).

4. **Start the container** (host network):

   ```bash
   podman compose up -d          # or: docker compose up -d
   ```

5. **Open the admin UI** at `http://<HOST>/admin` and log in.

6. **Point clients at the host** for DNS (or set the DHCP option if Pi-hole serves DHCP).

## Ports opened

| Port | Proto | Purpose |
|------|-------|---------|
| `53` | tcp | DNS |
| `53` | udp | DNS |
| `80` | tcp | Web UI |
| `443` | tcp | Web UI (HTTPS) |

## Verify

```bash
podman ps
dig @<HOST> example.com        # DNS resolves through Pi-hole
```

## Next

- Configure upstream DNS resolvers and blocklists.
- Decide whether Pi-hole or the router serves DHCP.
