# Nginx Proxy Manager — Setup

Step-by-step setup for the [Nginx Proxy Manager](README.md) container.

## Prerequisites

- Container runtime installed — run [`../Install.sh`](../Install.sh) once per VM.
- Ports `80`, `443`, and `81` free on the host (or pointed at this container).

## Steps

1. **Review `compose.yml`** and set your timezone:

   ```yaml
   environment:
     TZ: "Australia/Brisbane"     # change to your timezone
   ```

2. **Start the container**

   ```bash
   cd Servers/DESSVR01/DES-SERVICES/NGINX-PROXY-MANAGER
   podman compose up -d          # or: docker compose up -d
   ```

3. **Create the first admin account** at `http://<HOST>:81`.

4. **Add proxy hosts** — point them at the UIs to front (Grafana `:3000`, Wazuh dashboard `:443`, Pi-hole, etc.).

5. **Enable TLS** — request a Let's Encrypt certificate per proxy host (or upload a cert).

## Ports opened

| Port | Proto | Purpose |
|------|-------|---------|
| `80` | tcp | HTTP |
| `443` | tcp | HTTPS |
| `81` | tcp | Admin UI |

## Verify

```bash
podman ps                        # app container is Up
podman logs app | tail           # "Backend PID ... listening"
```

## Next

- Route Pi-hole, Grafana, and Wazuh through NPM to avoid `80`/`443` conflicts.
- Record proxy hosts and certificates in the README.
