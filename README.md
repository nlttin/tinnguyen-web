# Minimal Web Hosting Stack

Lightweight Nginx container serving static files from `site/` with structured JSON HTTP access logs emitted to `stdout`.

## Structure

- `Dockerfile`: `nginx:1.27-alpine` image binding dynamically to `$PORT` (default `8080`).
- `nginx/default.conf.tmpl`: JSON access log format, `/healthz` endpoint, and optional VPS syslog directive.
- `site/`: Static web files (`index.html`, `404.html`).
- `render.yaml`: Render Blueprint for free Docker web service deployment.
- `docker-compose.yml`: Local or VPS container execution.

## Local Verification

```bash
docker compose up --build
```

Verify response and JSON log output:

```bash
curl -i http://localhost:8080/
curl -i http://localhost:8080/healthz
```

## Deploy Options

### 1. Render (Blueprint)

1. Push this repository to GitHub.
2. In Render Dashboard, create a **New Blueprint** (or **Web Service** -> Docker) pointing to the repository.
3. Configure workspace log forwarding under **Workspace Settings -> Log Streams** (`syslog+tls://HOST:PORT` or HTTPS endpoint).

### 2. Google Cloud Run

```bash
gcloud run deploy tinnguyen-web \
  --source . \
  --region asia-southeast1 \
  --allow-unauthenticated
```

Route HTTP request logs via **Cloud Logging -> Log Router -> Create Sink**.

### 3. Self-Managed VPS (Docker)

1. Uncomment the `syslog` `access_log` line in `nginx/default.conf.tmpl` if direct syslog forwarding is needed.
2. Run `docker compose up -d --build`.
