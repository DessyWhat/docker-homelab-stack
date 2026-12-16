# DESSVR03

**Proxmox VE node** that runs the **Hermes agents** — an automation controller plus worker agents used to drive and offload tasks in the lab.

| Component | Documentation |
|-----------|---------------|
| Hermes agents (controller + workers) | [Hermes Agents/README.md](Hermes%20Agents/README.md) |

## Hardware

| Item | Value |
|------|-------|
| Model | Lenovo ThinkCentre M710q |
| RAM | 16 GB |
| Storage | 256 GB |
| Role | Proxmox VE node (agents) |
| OS | Proxmox VE `<VERSION>` |

## Role

- Proxmox cluster member (provides quorum)
- Host for the Hermes controller and worker VMs/containers
- Optional HA target alongside DESSVR02

## Install / setup

1. Install Proxmox VE on the M710q (bare metal).
2. Join the Proxmox cluster.
3. Create the Hermes controller and worker VMs.
4. Configure each agent per its `AGENT.md`.

## Open ports

| Port | Proto | Service | Source |
|------|-------|---------|--------|
| `8006` | tcp | Proxmox VE web UI | host |
| `<PORT>` | tcp | Hermes controller API / UI | host |
| `<PORT>` | tcp | Agent ↔ controller traffic | internal |

> Agent ports depend on the Hermes deployment — `<PLACEHOLDER>`.

## To be filled in

- [ ] Agent VM sizing
- [ ] Controller endpoint and auth model
- [ ] Host IP
