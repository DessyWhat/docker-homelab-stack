# LLDAP — Setup

Step-by-step setup for the [LLDAP](README.md) container.

## Prerequisites

- Container runtime installed — run [`../Install.sh`](../Install.sh) once per VM.
- A TLS certificate + key if you enable LDAPS (`LLDAP_LDAPS_OPTIONS__ENABLED=true`).

## Steps

1. **Create the environment file**

   ```bash
   cd Servers/DESSVR01/DES-SERVICES/LLDAP
   cp env.example .env
   ```

2. **Edit `.env`** and set strong, unique values:

   ```ini
   LLDAP_JWT_SECRET="<random long string>"
   LLDAP_KEY_SEED="<random string>"
   LLDAP_USER_PASS="<admin password>"
   ```

3. **Set the base DN** — edit `compose.yml` and change:

   ```yaml
   - LLDAP_LDAP_BASE_DN=dc=YOUR,dc=DOMAIN     # e.g. dc=homelab,dc=lan
   ```

4. **Place TLS certs** (only if using LDAPS). Mount `cert.pem` / `key.pem` into `/certs/`.

5. **Start the container**

   ```bash
   podman compose up -d          # or: docker compose up -d
   ```

6. **Open the admin UI** at `http://<HOST>:17170` and log in with the admin account.

## Ports opened

| Port | Proto | Purpose |
|------|-------|---------|
| `6360` | tcp | LDAPS |
| `17170` | tcp | Web UI |
| `3890` | tcp | Plain LDAP (disabled by default) |

## Verify

```bash
podman ps                    # lldap container is Up
podman logs lldap | tail     # no startup errors
```

## Next

- Bind other services (e.g. Nginx Proxy Manager / apps) to `ldap://<HOST>:6360`.
- Document the base DN and which services use LLDAP.
