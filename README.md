# TinnLinh Wedding Planning Web Hosting

Static wedding planning agency website (`TinnLinh`) served by Nginx (`nginx:1.27-alpine`) with structured JSON HTTP access logs emitted to `stdout`.

## Structure

- `Dockerfile`: `nginx:1.27-alpine` image binding dynamically to `$PORT` (default `8080`).
- `nginx/default.conf.tmpl`: JSON access log format (`json_access`), `/healthz` endpoint, and optional VPS syslog directive.
- `site/`: Static wedding planning studio landing page (`index.html`, `404.html`), adapted from `8bsite/wedding-planner-website-template` (MIT License).
- `LICENSE` & `CREDITS.md`: MIT code license and Unsplash photography attribution.
- `render.yaml`: Render Blueprint for free Docker web service deployment.
- `docker-compose.yml`: Local or VPS container execution.

## Local Verification

```bash
docker compose up --build
```

Verify endpoints:

```bash
curl -i http://localhost:8080/
curl -i http://localhost:8080/healthz
```

## Deploy Options

### 1. Render (Blueprint)

1. Push to GitHub (`main` branch).
2. In Render Dashboard, create a **New Blueprint** pointing to the repository.
3. Configure workspace log forwarding under **Integrations -> Observability -> Log Streams** (`HOST:PORT` for Syslog TLS or HTTPS URL).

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
