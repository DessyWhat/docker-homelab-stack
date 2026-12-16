# Twingate Connector — Setup

Step-by-step setup for the [Twingate connector](README.md) container (host network, outbound only).

## Prerequisites

- Container runtime installed — run [`../Install.sh`](../Install.sh) once per VM.
- A Twingate network with a connector created in the Twingate admin console (this issues the tokens).

## Steps

1. **Create the environment file**

   ```bash
   cd Servers/DESSVR01/DES-SERVICES/Twingate
   cp env.example .env
   ```

2. **Edit `.env`** with the values from the Twingate console:

   ```ini
   TWINGATE_NETWORK="<your network>"
   TWINGATE_ACCESS_TOKEN="<access token>"
   TWINGATE_REFRESH_TOKEN="<refresh token>"
   ```

3. **Start the container**

   ```bash
   podman compose up -d          # or: docker compose up -d
   ```

4. **Confirm the connector is healthy** in the Twingate admin console (it should move to "Connected").

## Ports opened

**None** — the connector is outbound-only and publishes no host ports.

## Verify

```bash
podman ps                                  # twingate-connector is Up
podman logs twingate-connector | tail      # connector reports connected
```

## Next

- Define which resources (hosts/CIDRs) the connector exposes.
- Assign user groups to those resources.
