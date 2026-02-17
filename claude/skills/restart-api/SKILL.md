---
name: restart-api
description: Start or restart the local API and MySQL using docker-compose, then verify both are healthy.
disable-model-invocation: true
allowed-tools: Bash
---

## Step 1 — Check current state

```bash
docker-compose ps
```

## Step 2 — Rebuild and start

Always rebuild the API image from the current source code, then start all services:

```bash
docker-compose up --build -d
```

This ensures the running binary reflects the current branch.

## Step 3 — Wait and verify

Wait a few seconds for the containers to be ready, then run:

```bash
docker-compose ps
```

Check that both services report a healthy/running state:
- `account-service-api` → should be **Up** on port 8080
- `mysql-container` → should be **Up** on port 3306

Also confirm the API is responding:

```bash
curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/accounts
```

Any HTTP response (even 200 or 404) means the API is up. A connection refused or empty response means it is not ready yet.

## Step 4 — Report back

Summarise:
- API status (Up / Down)
- MySQL status (Up / Down)
- API URL: `http://localhost:8080`
- If anything is not healthy, show the relevant logs: `docker-compose logs --tail=20 <service>`
