# INC-003: Nginx Web Server Service Failure

- **Severity:** Sev-1 (Production Outage)
- **Affected Component:** `/etc/nginx/sites-available/default`
- **Symptom:** Website stops responding (`ERR_CONNECTION_REFUSED`). `./scripts/health_check.sh` reports `Status: DOWN`.

## Triage & Diagnosis
1. Checked systemd status (`systemctl status nginx` showed `Active: failed`).
2. Validated Nginx syntax (`sudo nginx -t` flagged `unexpected "}"` in `/etc/nginx/sites-available/default`).
3. Reviewed recent daemon logs via `journalctl -xeu nginx --no-pager`.

## Root Cause
A missing semicolon (`;`) on the `root /var/www/html;` directive prevented Nginx worker processes from starting.

## Resolution
1. Restored the missing semicolon in `/etc/nginx/sites-available/default`.
2. Verified syntax (`sudo nginx -t` -> `syntax is ok`) and restarted (`sudo systemctl restart nginx`).
