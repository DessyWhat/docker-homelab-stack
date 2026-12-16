# LLDAP

Lightweight LDAP directory with a web front-end, run via `compose.yml`.

> Source: [`compose.yml`](compose.yml) · Env template: [`env.example`](env.example) · Setup steps: [LLDAP-Setup.md](LLDAP-Setup.md)

## What it does

LLDAP provides a small, simple LDAP server (users and groups) plus a modern web UI for managing it. It is used as the directory/identity backend for other services.

- Image: `lldap/lldap:stable`
- Data volume: `lldap_data` → `/data`
- Container user: `UID=1000`, `GID=1000`

## Published ports

| Port | Proto | Purpose |
|------|-------|---------|
| `6360` | tcp | LDAPS (LDAP over SSL) — `LLDAP_LDAPS_OPTIONS__ENABLED=true` |
| `17170` | tcp | Web front-end (admin UI) |
| `3890` | tcp | Plain LDAP — **commented out** (not recommended to expose) |

## Configuration / secrets

Set these in a local `.env` (copy from [`env.example`](env.example)):

| Variable | Purpose |
|----------|---------|
| `LLDAP_JWT_SECRET` | JWT signing secret |
| `LLDAP_KEY_SEED` | Key seed |
| `LLDAP_USER_PASS` | Admin password |

Other compose settings to review:

- `LLDAP_LDAP_BASE_DN` — set to your base DN (shipped as `dc=YOUR,dc=DOMAIN`)
- `TZ` — timezone (shipped as `America/Kentucky/Louisville`)
- `LLDAP_LDAPS_OPTIONS__CERT_FILE` / `__KEY_FILE` — TLS cert/key paths (`/certs/...`)
- Optional SMTP options for password reset (commented out)

> If a password contains `$`, escape it (e.g. `Pas$$word` sets `Pas$word`).

## Deploy

```bash
cp env.example .env      # then edit .env
podman compose up -d     # or: docker compose up -d
```

Then open the web UI at `http://<HOST>:17170`.

## To be filled in

- [ ] Base DN (`dc=...`)
- [ ] TLS cert/key placement
- [ ] Which services bind against LLDAP
