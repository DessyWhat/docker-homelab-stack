# DESSVR01

**Proxmox VE node** and the primary application host of the homelab. It runs two VM groups, each with its own stack:

| VM group | Purpose | Documentation |
|----------|---------|---------------|
| **DES-SIEM** | Wazuh SIEM + Grafana (+ Prometheus) | [DES-SIEM/README.md](DES-SIEM/README.md) |
| **DES-SERVICES** | LLDAP, Nginx Proxy Manager, Pi-hole, Twingate | [DES-SERVICES/README.md](DES-SERVICES/README.md) |

## Hardware

| Item | Value |
|------|-------|
| Model | Lenovo ThinkCentre M710q |
| RAM | 16 GB |
| Storage | 256 GB |
| Role | Proxmox VE node |
| OS | Proxmox VE `<VERSION>` |

## Role

- Hosts the SIEM stack (Wazuh manager/indexer/dashboard) that ingests logs from OPNsense, Suricata, and Wazuh agents
- Hosts Grafana (and Prometheus) for dashboards and alerting
- Hosts supporting services (identity, DNS, reverse proxy, zero-trust access)

## Install / setup

1. Install Proxmox VE on the M710q (bare metal).
2. Join the Proxmox cluster (`<CLUSTER_NAME>`).
3. Create the DES-SIEM and DES-SERVICES VMs (sizing in [docs/hardware.md](../../docs/hardware.md)).
4. Inside the DES-SERVICES VM, run [`DES-SERVICES/Install.sh`](DES-SERVICES/Install.sh) to install the container runtime.
5. Deploy the SIEM and services from their `compose.yml` files.

## Open ports (host / VMs)

The container stacks publish the ports below; the Proxmox host itself exposes only its management UI plus VM traffic.

| Port | Proto | Service | Source |
|------|-------|---------|--------|
| `8006` | tcp | Proxmox VE web UI | host |
| `443`, `1514`, `1515`, `1517`, `55000` | tcp | Wazuh (dashboard/agents/API) | DES-SIEM |
| `3000` | tcp | Grafana | DES-SIEM |
| `<PORT>` | tcp | Prometheus | DES-SIEM |
| `80`, `81`, `443` | tcp | Nginx Proxy Manager | DES-SERVICES |
| `53` | tcp+udp | Pi-hole DNS | DES-SERVICES |
| `6360`, `17170` | tcp | LLDAP | DES-SERVICES |

> Full port table and bind-address placeholders: [docs/network.md](../../docs/network.md).

## To be filled in

- [ ] Proxmox cluster name and quorum
- [ ] VM sizing (CPU/RAM/disk) per VM
- [ ] Storage layout and backup target
- [ ] LAN IP of the host and each VM
