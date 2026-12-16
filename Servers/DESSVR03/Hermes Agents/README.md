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

Run these steps on each VM — the controller and each worker.

### Step 1 — Install SSH

```bash
sudo apt install ssh
```

### Step 2 — Run the install script from Nous Research

```bash
curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash
```

### Step 3 — Controller (orchestrator)

The controller calls the workers over A2A, so it needs the outbound `a2a` toolset enabled and the worker peers registered. Replace the three IPs and `<TOKEN>` (one shared token across all machines):

```bash
hermes tools enable a2a --platform cli
hermes tools enable a2a --platform a2a

hermes config set a2a_agents '{"worker-a":{"url":"http://<WORKER_A_IP>:9900","auth":{"type":"bearer","token":"<TOKEN>"},"timeout":120,"capabilities":["web_search","research","coding","writing"]},"worker-b":{"url":"http://<WORKER_B_IP>:9900","auth":{"type":"bearer","token":"<TOKEN>"},"timeout":120,"capabilities":["web_search","research","coding","writing"]},"worker-c":{"url":"http://<WORKER_C_IP>:9900","auth":{"type":"bearer","token":"<TOKEN>"},"timeout":120,"capabilities":["web_search","research","coding","writing"]}}'
```

### Step 4 — Workers

In `hermes gateway setup`, set up A2A and give each worker the following. Change `A2A_AGENT_NAME` per worker (`worker-a`, `worker-b`, `worker-c`):

```
A2A_AGENT_NAME=worker-c
A2A_BEARER_TOKEN=<TOKEN>
A2A_HOST=0.0.0.0
A2A_PORT=9900
A2A_ALLOW_ALL_USERS=true
```

Restart the gateway on each machine after changing this, then verify from the controller:

```bash
curl -s -m 5 http://<WORKER_A_IP>:9900/.well-known/agent-card.json | head
```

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
