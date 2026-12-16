# docker-homelab-stack

> **⚠️ Active Development** — This project is under active development and subject to change. Directory layouts, container images, and integration interfaces may evolve between releases. Pin to a specific commit if you need stability.

A self-hosted homelab, **virtualized on Proxmox VE** and **containerized with Podman/Docker**. The rack pairs a router/firewall with a small Proxmox cluster that runs a SIEM (Wazuh), a visualization layer (Grafana), supporting identity/DNS/reverse-proxy services, and a set of automation agents.

Numbers that depend on final sizing or a live deployment are written as placeholders (`<LIKE_THIS>`) — the owner fills the exact figures in later.

---

## Architecture

```
  ┌───────────────────────┐                   ┌──────────────────────── SIEM (DESSVR01) ─────────────────────────┐
  │                       │                   │                                                                  │
  │       OPNsense        │─── Syslog ─────►  │   ┌────────────────────┐      ┌────────────────────────────┐     │
  │   Router + Firewall   │                   │   │   Wazuh Manager    │─────►│       Wazuh Indexer        │     │
  │  DESROUTER01 (Zotac)  │                   │   │    + Dashboard     │      │        (OpenSearch)        │     │
  │                       │─── Logs ───────►  │   └────────────────────┘      └────────────────────────────┘     │
  │   Suricata IDS/IPS    │                   │                                                                  │
  │                       │                   │   ┌────────────────────────────────────────────────────────┐     │
  └───────────────────────┘                   │   │     Log sources: OPNsense syslog · Suricata EVE ·      │     │
                                              │   │       Wazuh agents — normalized into the indexer       │     │
  ┌───────────────────────┐                   │   └────────────────────────────────────────────────────────┘     │
  │     Wazuh Agents      │─── Agent ──────►  │                                                                  │
  │    endpoints + VMs    │                   │                                                                  │
  └───────────────────────┘                   └──────────────────────────────────────────────────────────────────┘
                                                                                │
                                                                                │   Alerts / query
                                                                                ▼
  ┌───────────────────────┐                   ┌──────────────────────────────────────────────────────────────────┐
  │      Prometheus       │─── Metrics ────►  │           Grafana  —  dashboards · alerting · explore            │
  │   hardware/metrics    │                   │                                                                  │
  └───────────────────────┘                   └──────────────────────────────────────────────────────────────────┘
```

**Reading the diagram**

| Edge | Direction | Protocol / port | Purpose |
|------|-----------|-----------------|---------|
| OPNsense → SIEM | in | Syslog (UDP `<PORT>`) | Router / firewall logs |
| Suricata → SIEM | in | Logs (`<PORT>`) | IDS/IPS EVE events |
| Wazuh agents → SIEM | in | Wazuh agent (`TCP 1514`) | Endpoint/VMs telemetry |
| SIEM → Grafana | out | Data source (`<PORT>`) | Wazuh / log dashboards |
| Prometheus → Grafana | out | Metrics (`<PORT>`) | Hardware & service metrics |

---

## Hardware

| Component | Role | Specification |
|-----------|------|---------------|
| **4× Lenovo ThinkCentre M710q** | Proxmox VE cluster nodes | 16 GB RAM · 256 GB storage each |
| **1× Zotac Zbox** | Router / firewall (`DESROUTER01`) | Router OS (OPNsense), `<SPEC>` |
| **1× Apple Mac mini (2012)** | Test device — deploying & patching VMs | `<SPEC>` |

> The three numbered servers (`DESSVR01`–`DESSVR03`) are the Proxmox VE nodes; `DESROUTER01` is the edge router. The Mac mini is a staging/test box for VM images and patch rehearsals, not a production node.

---

## Memory Budget

Per-node and per-service memory is sized to the 16 GB-per-node hardware above. Exact figures are placeholders until each VM is profiled.

| Node / Service | Memory | Notes |
|----------------|--------|-------|
| **DESSVR01 (Proxmox host)** | `<GB>` | Hypervisor overhead + ZFS/ARC |
| ↳ DES-SERVICES VMs | `<GB>` | LLDAP, Nginx Proxy Manager, Pi-hole, Twingate |
| ↳ DES-SIEM VM (Wazuh) | `<GB>` | Wazuh manager + indexer + dashboard |
| ↳ DES-SIEM VM (Grafana) | `<GB>` | Grafana + Prometheus |
| **DESSVR02 (Proxmox host)** | `<GB>` | HA / replication target |
| **DESSVR03 (Proxmox host)** | `<GB>` | Hermes agents |
| **DESROUTER01 (Zotac)** | `<GB>` | Router OS |

---

## Services

Ports are taken from each service's `compose.yml`. Where a value is not fixed in the repo it is shown as a placeholder.

| Service | Host | Published ports | Description |
|---------|------|-----------------|-------------|
| **Wazuh Manager** | DESSVR01 (DES-SIEM) | `1514/tcp` · `1515/tcp` · `1517/tcp` · `55000/tcp` | Agents, enrollment, API |
| **Wazuh Dashboard** | DESSVR01 (DES-SIEM) | `443/tcp` | SIEM web UI (HTTPS) |
| **Grafana** | DESSVR01 (DES-SIEM) | `3000/tcp` | Dashboards & alerting |
| **Prometheus** | DESSVR01 (DES-SIEM) | `<PORT>` | Hardware & service metrics scraping |
| **Nginx Proxy Manager** | DESSVR01 (DES-SERVICES) | `80/tcp` · `81/tcp` · `443/tcp` | Reverse proxy + admin UI |
| **Pi-hole** | DESSVR01 (DES-SERVICES) | `53/tcp` · `53/udp` · `80/tcp` · `443/tcp` | DNS sinkhole / DHCP (host network) |
| **LLDAP** | DESSVR01 (DES-SERVICES) | `6360/tcp` · `17170/tcp` | Lightweight LDAP + web UI |
| **Twingate Connector** | DESSVR01 (DES-SERVICES) | *none (egress only)* | Zero-trust access (host network) |

---

## Network Exposure

Docker/Podman published ports bypass the host firewall, so bind addresses are the real access control. Fill these in per deployment.

| Variable / Setting | Default | Controls |
|--------------------|---------|----------|
| SIEM management bind | `<IP>` | Wazuh dashboard `443`, API `55000` |
| SIEM ingest bind | `<IP>` | Wazuh agents `1514/1515`, syslog, Suricata logs |
| Grafana bind | `<IP>` | Grafana `3000` |
| Services bind | `<IP>` | Nginx Proxy Manager `80/81/443`, Pi-hole `53/80/443`, LLDAP `6360/17170` |
| Firewall / VLAN scheme | `<PLACEHOLDER>` | Router rules, VLANs, allowed source networks |

> **TODO:** document the LAN subnet, VLAN IDs, and which ports are reachable from where. See [`docs/network.md`](docs/network.md).

---

## Quick Start

> These steps describe the intended flow. Confirm device names and paths against your hardware before running anything.

```bash
# 1. Clone the repository
git clone https://github.com/DessyWhat/docker-homelab-stack.git
cd docker-homelab-stack

# 2. Provision the Proxmox cluster nodes (DESSVR01-03) via the Proxmox UI/ISO,
#    then create the DES-SERVICES and DES-SIEM VMs on DESSVR01.

# 3. Inside the DES-SERVICES VM, install the container runtime:
cd Servers/DESSVR01/DES-SERVICES
sudo bash Install.sh          # installs Podman + Docker, enables sockets, creates service dirs

# 4. For each service, copy its env template and fill in secrets:
#    (LLDAP/, Pi-Hole/, Twingate/ each ship an env template)
cp LLDAP/env.example LLDAP/.env

# 5. Bring the services up (Podman or Docker Compose), one directory at a time:
cd LLDAP && podman compose up -d

# 6. Deploy the SIEM (Wazuh) and Grafana from their compose files under DES-SIEM/.
```

### After Installation

| UI | URL | Notes |
|----|-----|-------|
| Wazuh Dashboard | `https://<SIEM_IP>:443` | SIEM / EDR dashboard |
| Grafana | `http://<SIEM_IP>:3000` | Dashboards & alerting |
| Nginx Proxy Manager | `http://<SERVICES_IP>:81` | Proxy admin UI |
| Pi-hole | `http://<SERVICES_IP>/admin` | DNS sinkhole UI |
| LLDAP | `http://<SERVICES_IP>:17170` | Lightweight identity UI |

---

## Directory Structure

```
docker-homelab-stack/
├── README.md                                   # This file
├── LICENSE
├── docs/
│   ├── README.md                               # Documentation index
│   ├── architecture.md                         # Topology & data-flow detail
│   ├── network.md                              # Ports, VLANs, exposure
│   ├── hardware.md                              # Host inventory & memory budget
│   └── troubleshooting.md                       # Common issues & fixes
├── media/
│   └── screenshots/                            # Screenshots (added later)
└── Servers/
    ├── DESROUTER01/                            # Zotac Zbox — router / firewall
    │   └── README.md
    ├── DESSVR01/                               # Proxmox node
    │   ├── README.md
    │   ├── DES-SIEM/                           # SIEM stack
    │   │   ├── README.md
    │   │   ├── Grafana/
    │   │   │   ├── README.md
    │   │   │   ├── compose.yml
    │   │   │   └── Grafana-Setup.md
    │   │   └── Wazuh/
    │   │       ├── README.md
    │   │       ├── compose.yml
    │   │       └── Wazuh-Setup.md
    │   └── DES-SERVICES/                       # Supporting services
    │       ├── README.md
    │       ├── Install.sh
    │       ├── LLDAP/            (README.md, compose.yml, env.example, LLDAP-Setup.md)
    │       ├── NGINX-PROXY-MANAGER/ (README.md, compose.yml, NPM-Setup.md)
    │       ├── Pi-Hole/          (README.md, compose.yml, env.exmple, Pi-Setup.md)
    │       └── Twingate/         (README.md, compose.yml, env.example, Twingate-Setup.md)
    ├── DESSVR02/                               # Proxmox node (HA)
    │   └── README.md
    └── DESSVR03/                               # Proxmox node (agents)
        ├── README.md
        └── Hermes Agents/
            ├── README.md
            ├── Hermes Controller/  (README.md, AGENT.md)
            └── Hermes Worker Agents/ (Worker 1-3/)
```

---

## Documentation

| Document | Description |
|----------|-------------|
| [docs/README.md](docs/README.md) | Index of all server & service documentation |
| [docs/architecture.md](docs/architecture.md) | Topology, data flows, and component roles |
| [docs/network.md](docs/network.md) | Ports, bind addresses, VLAN / exposure plan |
| [docs/hardware.md](docs/hardware.md) | Host inventory and memory budget |
| [docs/troubleshooting.md](docs/troubleshooting.md) | Common issues and fixes |
| [Servers/DESROUTER01/README.md](Servers/DESROUTER01/README.md) | Router / firewall |
| [Servers/DESSVR01/README.md](Servers/DESSVR01/README.md) | Proxmox node (SIEM + services) |
| [Servers/DESSVR02/README.md](Servers/DESSVR02/README.md) | Proxmox node (HA) |
| [Servers/DESSVR03/README.md](Servers/DESSVR03/README.md) | Proxmox node (agents) |
| [Servers/DESSVR01/DES-SIEM/README.md](Servers/DESSVR01/DES-SIEM/README.md) | SIEM stack overview |
| [Servers/DESSVR01/DES-SERVICES/README.md](Servers/DESSVR01/DES-SERVICES/README.md) | Supporting services overview |

---

## Screenshots

Screenshots will be added later. See [`media/screenshots/`](media/screenshots/).

---

## Roadmap

- [ ] Fill in exact memory budget, hardware specs, and network scheme
- [ ] Add screenshots (Wazuh dashboard, Grafana dashboards, router UI)
- [ ] Add Prometheus scrape configuration and Grafana data source provisioning
- [ ] Document Proxmox cluster / HA and backup strategy
- [ ] Harden network exposure (loopback / VLAN binds, `DOCKER-USER` rules)
- [ ] Add automated deployment scripts per service

---

## License

This project is licensed under the [Apache License 2.0](LICENSE).
