# INC-001: Public Web Endpoint Unreachable

- **Severity:** Sev-2 (Service Unavailable)
- **Affected Component:** AWS EC2 Security Group / HTTP Ingress
- **Symptom:** End users receive `ERR_CONNECTION_TIMED_OUT` when accessing `http://<EC2-PUBLIC-IP>`.

## Triage & Diagnosis
1. Verified service health locally via SSH (`./scripts/health_check.sh` and `curl -I http://localhost` returned `HTTP/1.1 200 OK`).
2. Checked host-level firewall (`sudo ufw status` returned `Status: inactive`).
3. Inspected AWS VPC Security Group inbound rules and confirmed TCP Port `80` (HTTP) was missing.

## Root Cause
The EC2 instance's attached Security Group lacked an inbound allow rule for HTTP (TCP Port 80), causing the AWS hypervisor to drop incoming web requests before reaching the OS.

## Resolution
1. Navigated to **EC2 Console → Security Groups → Edit inbound rules**.
2. Added rule: **Type:** `HTTP` | **Protocol:** `TCP` | **Port:** `80` | **Source:** `0.0.0.0/0`.
3. Verified external connectivity via browser and `curl -I http://<EC2-PUBLIC-IP>` (`200 OK`).
