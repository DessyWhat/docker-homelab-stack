# Hardware Inventory

Reference hardware for this homelab. Exact specs marked `<...>` are placeholders.

## Hosts

| Host | Role | Hardware | RAM | Storage | Notes |
|------|------|----------|-----|---------|-------|
| `DESROUTER01` | Router / firewall | Zotac Zbox | `<GB>` | `<GB>` | Router OS (OPNsense) |
| `DESSVR01` | Proxmox VE node | Lenovo ThinkCentre M710q | 16 GB | 256 GB | Runs DES-SIEM + DES-SERVICES VMs |
| `DESSVR02` | Proxmox VE node | Lenovo ThinkCentre M710q | 16 GB | 256 GB | HA / replication target |
| `DESSVR03` | Proxmox VE node | Lenovo ThinkCentre M710q | 16 GB | 256 GB | Hermes agents |
| (4th M710q) | Proxmox VE node / spare | Lenovo ThinkCentre M710q | 16 GB | 256 GB | `<ROLE>` |
| Mac mini (2012) | Test / staging | Apple Mac mini (2012) | `<GB>` | `<GB>` | Deploying & patching VMs |

> Four Lenovo ThinkCentre M710q units are available. Three are named (`DESSVR01`–`DESSVR03`); document the fourth unit's role when decided.

## Memory budget

Per-node and per-VM memory allocation. Fill in once each VM is profiled.

| Allocation | Memory | Notes |
|------------|--------|-------|
| `DESSVR01` hypervisor | `<GB>` | Proxmox + ZFS/ARC |
| ↳ DES-SERVICES VM (as a whole) | `<GB>` | LLDAP, NPM, Pi-hole, Twingate |
| ↳ DES-SIEM VM (Wazuh) | `<GB>` | Manager + indexer + dashboard |
| ↳ DES-SIEM VM (Grafana/Prometheus) | `<GB>` | |
| `DESSVR02` hypervisor | `<GB>` | |
| `DESSVR03` hypervisor | `<GB>` | |
| `DESROUTER01` | `<GB>` | |
| **Total** | `<GB>` | Sum across the cluster |

## Storage

| Host | Device | Purpose |
|------|--------|---------|
| All M710q | 256 GB internal | Proxmox OS + VM disks |
| `<HOST>` | `<DEVICE>` | `<PURPOSE>` |

> **TODO:** record the Proxmox cluster name, quorum setup, and backup target.
