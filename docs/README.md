# Documentation Index

Central index for the `docker-homelab-stack` documentation. Every server and service README is linked from here.

## Top-level docs

| Document | Description |
|----------|-------------|
| [../README.md](../README.md) | Project overview, architecture diagram, hardware |
| [architecture.md](architecture.md) | Topology, data flows, component roles |
| [network.md](network.md) | Ports, bind addresses, VLAN / exposure plan |
| [hardware.md](hardware.md) | Host inventory and memory budget |
| [troubleshooting.md](troubleshooting.md) | Common issues and fixes |

## Servers

| Server | Role | Documentation |
|--------|------|---------------|
| **DESROUTER01** | Router / firewall (Zotac Zbox) | [../Servers/DESROUTER01/README.md](../Servers/DESROUTER01/README.md) |
| **DESSVR01** | Proxmox VE node (SIEM + services) | [../Servers/DESSVR01/README.md](../Servers/DESSVR01/README.md) |
| **DESSVR02** | Proxmox VE node (HA) | [../Servers/DESSVR02/README.md](../Servers/DESSVR02/README.md) |
| **DESSVR03** | Proxmox VE node (agents) | [../Servers/DESSVR03/README.md](../Servers/DESSVR03/README.md) |
| **Mac mini (2012)** | VM test / patch staging | [hardware.md](hardware.md) |

## Services

### DES-SIEM (on DESSVR01)

| Service | Documentation |
|---------|---------------|
| SIEM overview | [../Servers/DESSVR01/DES-SIEM/README.md](../Servers/DESSVR01/DES-SIEM/README.md) |
| Wazuh | [../Servers/DESSVR01/DES-SIEM/Wazuh/README.md](../Servers/DESSVR01/DES-SIEM/Wazuh/README.md) |
| Grafana | [../Servers/DESSVR01/DES-SIEM/Grafana/README.md](../Servers/DESSVR01/DES-SIEM/Grafana/README.md) |

### DES-SERVICES (on DESSVR01)

| Service | Documentation |
|---------|---------------|
| Services overview + installer | [../Servers/DESSVR01/DES-SERVICES/README.md](../Servers/DESSVR01/DES-SERVICES/README.md) |
| LLDAP | [../Servers/DESSVR01/DES-SERVICES/LLDAP/README.md](../Servers/DESSVR01/DES-SERVICES/LLDAP/README.md) |
| Nginx Proxy Manager | [../Servers/DESSVR01/DES-SERVICES/NGINX-PROXY-MANAGER/README.md](../Servers/DESSVR01/DES-SERVICES/NGINX-PROXY-MANAGER/README.md) |
| Pi-hole | [../Servers/DESSVR01/DES-SERVICES/Pi-Hole/README.md](../Servers/DESSVR01/DES-SERVICES/Pi-Hole/README.md) |
| Twingate | [../Servers/DESSVR01/DES-SERVICES/Twingate/README.md](../Servers/DESSVR01/DES-SERVICES/Twingate/README.md) |

### Agents (on DESSVR03)

| Component | Documentation |
|-----------|---------------|
| Hermes Agents | [../Servers/DESSVR03/Hermes Agents/README.md](../Servers/DESSVR03/Hermes Agents/README.md) |
