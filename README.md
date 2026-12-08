# AWS EC2 Web Server — Technical Support & Incident Runbook

A production-style troubleshooting lab and Standard Operating Procedure (SOP) repository built on **AWS EC2 (Ubuntu LTS + Nginx)**. Designed to demonstrate structured, layer-by-layer Root Cause Analysis (RCA) across cloud networking, Linux permissions, web services, storage, and compute monitoring.

## Architecture & Environment
- **Compute:** AWS EC2 (`t2.micro` / `t3.micro`, Ubuntu Server LTS)
- **Web Stack:** Nginx HTTP Server
- **Network Security:** AWS VPC Security Groups + Ubuntu UFW
- **Observability:** Custom Bash Diagnostic Script (`scripts/health_check.sh`) + AWS CloudWatch CPU Alarm (`>70%`) + SNS Email Alerting

---

## Standard Triage Workflow (Layer-by-Layer)

When an incident ticket arrives, diagnostics follow a strict bottom-up / outside-in isolation model:

1. **Automated Health Triage:** Run `./scripts/health_check.sh` to capture service state, listening sockets, disk capacity, memory, and top CPU consumers in under 2 seconds.
2. **Application & Service Layer:** Verify `systemctl status nginx`, test configuration syntax (`nginx -t`), and inspect daemon logs (`journalctl -xeu nginx`).
3. **Host OS & Firewall Layer:** Verify local socket binding (`ss -tulpn`), host firewall rules (`ufw status`), and local loopback response (`curl -I http://localhost`).
4. **Cloud Infrastructure Layer:** Inspect AWS EC2 instance status checks, Security Group inbound/outbound rules, and CloudWatch resource metrics.

---

## Incident Runbook Index

| Ticket ID | Incident Summary | Layer | Primary Diagnostic Tools | Runbook |
| :--- | :--- | :--- | :--- | :--- |
| **INC-001** | Production web server unreachable externally (`ERR_CONNECTION_TIMED_OUT`) | Cloud Network | `curl`, `ss -tulpn`, AWS Security Groups | [View SOP](runbooks/INC-001-site-unreachable.md) |
| **INC-002** | Admin SSH authentication rejected (`UNPROTECTED PRIVATE KEY FILE`) | Access / IAM | `ssh -v`, `ls -l`, `chmod` | [View SOP](runbooks/INC-002-ssh-access-denied.md) |
| **INC-003** | HTTP service down after config deployment (`502` / Connection Refused) | Application | `nginx -t`, `systemctl`, `journalctl -xeu` | [View SOP](runbooks/INC-003-nginx-service-crash.md) |
| **INC-004** | Write failures & log errors (`No space left on device`) | Storage (EBS) | `df -h`, `du -sh`, `lsof +L1` | [View SOP](runbooks/INC-004-disk-exhaustion.md) |
| **INC-005** | Server latency spike & CloudWatch CPU alarm (`>70%`) | Compute | `top`, `ps`, `kill`, CloudWatch Metrics | [View SOP](runbooks/INC-005-high-cpu-spike.md) |

---

## Cloud Firewall vs. OS Firewall Reference

| Dimension | AWS Security Group | Ubuntu UFW (Host Firewall) |
| :--- | :--- | :--- |
| **Enforcement Point** | AWS Hypervisor / Elastic Network Interface (ENI) | Linux Kernel (`netfilter` / `iptables`) inside OS |
| **Packet Visibility** | Dropped packets never reach the EC2 instance | Packets reach the instance interface before OS drops them |
| **Default Behavior** | Implicit Deny all inbound; Allow all outbound | Disabled by default on Ubuntu AMIs |
| **State Tracking** | Stateful (return traffic automatically permitted) | Stateful (when configured with standard rules) |
