# Nginx Proxy Manager

Reverse proxy with a web admin UI and automatic Let's Encrypt TLS, run via `compose.yml`.

> Source: [`compose.yml`](compose.yml) · Setup steps: [NPM-Setup.md](NPM-Setup.md)

## What it does

Nginx Proxy Manager (NPM) fronts the lab's web UIs: it terminates TLS, routes by hostname, and manages certificates through a friendly admin interface.

- Image: `docker.io/jc21/nginx-proxy-manager:2.17.1`
- Restart policy: `unless-stopped`
- Data volumes: `./data` → `/data`, `./letsencrypt` → `/etc/letsencrypt`

## Published ports

| Port | Proto | Purpose |
|------|-------|---------|
| `80` | tcp | HTTP (proxied traffic / redirects) |
| `443` | tcp | HTTPS (proxied traffic) |
| `81` | tcp | Admin UI |

## Configuration

No env template is shipped; timezone is set inline in `compose.yml`:

- `TZ` — shipped as `Australia/Brisbane` (change to your local timezone)

## Deploy

```bash
podman compose up -d     # or: docker compose up -d
```

Then open the admin UI at `http://<HOST>:81` and create the first admin account.

> **Port conflict:** NPM claims `80`/`443`. Route Pi-hole and other UIs *through* NPM (proxy host) instead of publishing `80`/`443` a second time.

## To be filled in

- [ ] Proxy hosts (which UIs are fronted)
- [ ] TLS / Let's Encrypt setup (domain + DNS challenge)
- [ ] Timezone
