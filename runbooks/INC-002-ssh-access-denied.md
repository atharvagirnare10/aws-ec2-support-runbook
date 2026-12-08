# INC-002: Administrative SSH Connection Rejected

- **Severity:** Sev-2 (Management Access Blocked)
- **Affected Component:** Client SSH Key Permissions
- **Symptom:** Running `ssh -i ec2-lab-key.pem ubuntu@<EC2-PUBLIC-IP>` fails with `WARNING: UNPROTECTED PRIVATE KEY FILE!` and `bad permissions`.

## Triage & Diagnosis
1. Executed verbose SSH test (`ssh -v -i ec2-lab-key.pem ubuntu@<EC2-PUBLIC-IP>`), confirming client aborted prior to network handshake.
2. Audited local file permissions (`ls -l ec2-lab-key.pem`), showing `-rwxrwxrwx` (`0777`).

## Root Cause
OpenSSH enforces strict file-mode security checks and refuses to use private key files readable by group or world users.

## Resolution
1. Restricted key file permissions to owner read-only: `chmod 400 ec2-lab-key.pem`.
2. Re-established SSH session cleanly.
