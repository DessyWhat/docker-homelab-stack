# Network & Ports

Port and exposure reference. Values marked `<...>` are placeholders the owner fills in from the live deployment.

## Ports by service

Ports are derived from each service's `compose.yml`. `host network` means the container shares the host's network namespace (no Docker port mapping).

| Service | Host | Port(s) | Proto | Exposure | Source |
|---------|------|---------|-------|----------|--------|
| Wazuh Manager — agents | DES-SIEM | `1514` | tcp | `<BIND>` | `Wazuh/compose.yml` |
| Wazuh Manager — enrollment | DES-SIEM | `1515` | tcp | `<BIND>` | `Wazuh/compose.yml` |
| Wazuh Manager — cluster | DES-SIEM | `1517` | tcp | internal | `Wazuh/compose.yml` |
| Wazuh Manager — API | DES-SIEM | `55000` | tcp | `<BIND>` | `Wazuh/compose.yml` |
| Wazuh Dashboard | DES-SIEM | `443` | tcp | `<BIND>` | `Wazuh/compose.yml` |
| Wazuh Indexer | DES-SIEM | `9200` | tcp | internal | `Wazuh/compose.yml` |
| Grafana | DES-SIEM | `3000` | tcp | `<BIND>` | `Grafana/compose.yml` |
| Prometheus | DES-SIEM | `<PORT>` | tcp | `<BIND>` | *not yet in repo* |
| Syslog (OPNsense) | DES-SIEM | `<PORT>` | udp | `<BIND>` | *not yet in repo* |
| Suricata logs | DES-SIEM | `<PORT>` | tcp/udp | `<BIND>` | *not yet in repo* |
| Nginx Proxy Manager | DES-SERVICES | `80`, `443` | tcp | `<BIND>` | `NGINX-PROXY-MANAGER/compose.yml` |
| Nginx Proxy Manager admin | DES-SERVICES | `81` | tcp | `<BIND>` | `NGINX-PROXY-MANAGER/compose.yml` |
| Pi-hole DNS | DES-SERVICES | `53` | tcp+udp | `<BIND>` | `Pi-Hole/compose.yml` |
| Pi-hole web | DES-SERVICES | `80`, `443` | tcp | `<BIND>` | `Pi-Hole/compose.yml` |
| LLDAP LDAPS | DES-SERVICES | `6360` | tcp | `<BIND>` | `LLDAP/compose.yml` |
| LLDAP web UI | DES-SERVICES | `17170` | tcp | `<BIND>` | `LLDAP/compose.yml` |
| LLDAP LDAP (disabled) | DES-SERVICES | `3890` | tcp | commented out | `LLDAP/compose.yml` |
| Twingate connector | DES-SERVICES | — | — | egress only | `Twingate/compose.yml` |

> **Note on port conflicts:** `80/443` are published by both Nginx Proxy Manager and Pi-hole, and Wazuh Dashboard also binds `443`. Nginx Proxy Manager is intended to front the other web UIs; confirm which service owns each port on the host before deploying them together.

## Bind addresses

| Setting | Placeholder | What it controls |
|---------|-------------|------------------|
| SIEM management bind | `<SIEM_MGMT_IP>` | Wazuh dashboard `443`, API `55000` |
| SIEM ingest bind | `<SIEM_INGEST_IP>` | Wazuh agents `1514/1515`, syslog, Suricata |
| Grafana bind | `<GRAFANA_IP>` | Grafana `3000` |
| Services bind | `<SERVICES_IP>` | NPM `80/81/443`, Pi-hole `53/80/443`, LLDAP `6360/17170` |

## Network plan (to fill in)

- LAN subnet: `<CIDR>`
- Gateway (router): `<IP>`
- VLANs: `<VLAN_ID → purpose>`
- DNS resolver: `<IP>` (Pi-hole)
- Remote access: Twingate (zero-trust), plus `<OTHER>`
- Firewall rules: `<SUMMARY>`

> Published container ports bypass the host firewall (ufw/iptables INPUT). Restrict them at the bind address, on the router, or with a `DOCKER-USER` chain rule.
