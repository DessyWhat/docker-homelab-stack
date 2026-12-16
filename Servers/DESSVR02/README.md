# DESSVR02

**Proxmox VE node** created in the cluster as a **High Availability (HA)** device, ready to take over the two VMs that run on [`DESSVR01`](../DESSVR01/README.md) (the DES-SIEM and DES-SERVICES VMs).

## Hardware

| Item | Value |
|------|-------|
| Model | Lenovo ThinkCentre M710q |
| RAM | 16 GB |
| Storage | 256 GB |
| Role | Proxmox VE node (HA) |
| OS | Proxmox VE `<VERSION>` |

## Role

- Proxmox cluster member (provides quorum)
- HA target for the DESSVR01 VMs — enables migration / failover
- Replication target for VM disks (`<ZFS/CEPH>`)

## Install / setup

1. Install Proxmox VE on the M710q (bare metal).
2. Join the same cluster as `DESSVR01`.
3. Configure shared storage or ZFS replication for the HA VMs.
4. Define HA resources / groups for the DES-SIEM and DES-SERVICES VMs.

## Open ports

| Port | Proto | Service | Source |
|------|-------|---------|--------|
| `8006` | tcp | Proxmox VE web UI | host |
| `<PORT>` | `<PROTO>` | Replication / cluster traffic | host |

> Cluster communication and replication ports depend on the Proxmox version and storage backend — `<PLACEHOLDER>`.

## To be filled in

- [ ] HA group / failover configuration
- [ ] Replication type (ZFS / Ceph) and schedule
- [ ] Confirm which VMs can run here
- [ ] Host IP
