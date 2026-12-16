# DES-SERVICES

Supporting, always-on network and identity services, run as containers on a VM on [`DESSVR01`](../README.md). These are the "infrastructure" services that the rest of the lab depends on.

## Services

| Service | Directory | Published ports | Purpose |
|---------|-----------|-----------------|---------|
| LLDAP | [`LLDAP/`](LLDAP/README.md) | `6360`, `17170` | Lightweight LDAP directory + web UI |
| Nginx Proxy Manager | [`NGINX-PROXY-MANAGER/`](NGINX-PROXY-MANAGER/README.md) | `80`, `81`, `443` | Reverse proxy + TLS + admin UI |
| Pi-hole | [`Pi-Hole/`](Pi-Hole/README.md) | `53` (tcp+udp), `80`, `443` | DNS sinkhole / DHCP |
| Twingate Connector | [`Twingate/`](Twingate/README.md) | *none (egress)* | Zero-trust remote access |

> **Port conflict note:** Nginx Proxy Manager and Pi-hole both take `80`/`443`. Front Pi-hole (and other UIs) *through* Nginx Proxy Manager rather than publishing `80/443` twice.

## The installer — [`Install.sh`](Install.sh)

`Install.sh` prepares a fresh Ubuntu VM to run these containers. It is **idempotent-ish** (safe to re-run) and does the following, in order:

1. **Installs Podman** — `apt-get install podman`.
2. **Creates the `podman` group** and adds the current user (`dessy`) to it, so the user can talk to the Podman socket without `sudo`.
3. **Enables the Podman socket over a group** — writes a systemd drop-in (`/etc/systemd/system/podman.socket.d/override.conf`) that sets `SocketMode=0660`, `SocketUser=root`, `SocketGroup=podman`.
4. **Adds Docker's official APT repository** — installs the Docker GPG key to `/etc/apt/keyrings/docker.asc` and the `docker.sources` list, then `apt update`.
5. **Installs Docker** — `docker-ce`, `docker-ce-cli`, `containerd.io`, `docker-buildx-plugin`, `docker-compose-plugin`.
6. **Enables services** — `docker.service`, `docker.socket`, `podman.socket`, `podman.service`.
7. **Creates the service directories** — `podman/` with `twingate/`, `pihole/`, `nginx/`, and `lldap/` subdirectories.

### Ports the installer opens

`Install.sh` itself opens **no inbound ports** — it only installs the runtimes and creates directories. Ports are opened later by each service's `compose.yml`:

| Service | Port(s) |
|---------|---------|
| LLDAP | `6360/tcp`, `17170/tcp` |
| Nginx Proxy Manager | `80/tcp`, `81/tcp`, `443/tcp` |
| Pi-hole | `53/tcp`, `53/udp`, `80/tcp`, `443/tcp` |
| Twingate | none (outbound only) |

> After running the installer, log out/in (or `newgrp podman`) so the group change applies.

## Deploying

Each service is deployed from its own directory:

```bash
cd LLDAP                 # or NGINX-PROXY-MANAGER / Pi-Hole / Twingate
cp env.example .env      # fill in secrets
podman compose up -d     # or: docker compose up -d
```

## Documentation

- [LLDAP](LLDAP/README.md) · [LLDAP setup](LLDAP/LLDAP-Setup.md)
- [Nginx Proxy Manager](NGINX-PROXY-MANAGER/README.md) · [NPM setup](NGINX-PROXY-MANAGER/NPM-Setup.md)
- [Pi-hole](Pi-Hole/README.md) · [Pi-hole setup](Pi-Hole/Pi-Setup.md)
- [Twingate](Twingate/README.md) · [Twingate setup](Twingate/Twingate-Setup.md)
- [Network / ports reference](../../../docs/network.md)
