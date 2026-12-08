# INC-005: Sustained High CPU Utilization Alert

- **Severity:** Sev-2 (Performance Degradation)
- **Affected Component:** EC2 vCPU / Runaway User Process
- **Symptom:** CloudWatch triggered `High-CPU-Alarm (>70%)` via SNS email notification; SSH session responsiveness degraded.

## Triage & Diagnosis
1. Inspected real-time process utilization via `top`, identifying process `yes` consuming `99.7%` CPU.
2. Verified command arguments via `ps -fp <PID>`.

## Root Cause
A runaway background process (`yes > /dev/null`) saturated vCPU cycles, triggering the CloudWatch threshold alert.

## Resolution
1. Terminated the offending process: `kill -9 <PID>`.
2. Monitored `top` and the AWS CloudWatch CPUUtilization graph until utilization returned to baseline (`<2%`).
