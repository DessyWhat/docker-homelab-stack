# Hermes Agents

Automation fleet running on [`DESSVR03`](../README.md): one **controller** and three **worker agents**. These are software agents (not containers published by this repo) documented here as part of the lab.

## Components

| Component | Path | Role |
|-----------|------|------|
| Hermes Controller | [`Hermes Controller/`](Hermes%20Controller/README.md) | Schedules work, dispatches tasks to workers |
| Worker 1 | [`Hermes Worker Agents/Worker 1/`](Hermes%20Worker%20Agents/Worker%201/AGENT.MD) | Executes tasks |
| Worker 2 | [`Hermes Worker Agents/Worker 2/`](Hermes%20Worker%20Agents/Worker%202/AGENT.md) | Executes tasks |
| Worker 3 | [`Hermes Worker Agents/Worker 3/`](Hermes%20Worker%20Agents/Worker%203/AGENT.md) | Executes tasks |

Each component has an `AGENT.md` describing its configuration.

## Install / setup

1. Create the controller and worker VMs on `DESSVR03`.
2. Apply each component's `AGENT.md` configuration.
3. Point each worker at the controller endpoint (`<CONTROLLER_URL>`).
4. Verify workers register with the controller.

## Open ports

| Port | Proto | Service | Source |
|------|-------|---------|--------|
| `<PORT>` | tcp | Controller API / UI | host |
| `<PORT>` | tcp | Worker ↔ controller | internal |

> Placeholders until the agent networking design is finalized.

## To be filled in

- [ ] Controller deployment (VM vs container) and endpoint
- [ ] Worker enrollment / authentication
- [ ] Task types each worker handles
