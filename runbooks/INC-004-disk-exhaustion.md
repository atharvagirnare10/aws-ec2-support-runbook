# INC-004: Root Volume Disk Exhaustion

- **Severity:** Sev-2 (Degraded System / Write Failures)
- **Affected Component:** Root EBS Volume (`/dev/root`)
- **Symptom:** Commands and logs fail with `No space left on device`.

## Triage & Diagnosis
1. Checked filesystem capacity (`df -h` showed `/` at `100%` usage).
2. Located large files via `sudo du -sh /* 2>/dev/null | sort -hr` and `sudo du -sh /tmp/*`, identifying `/tmp/bigfile.img`.
3. Checked for unlinked open files via `sudo lsof +L1`.

## Root Cause
An uncleaned temporary artifact (`/tmp/bigfile.img`) exhausted all free blocks on the root EBS volume.

## Resolution
1. Removed the bloated file: `sudo rm /tmp/bigfile.img`.
2. Confirmed disk space recovery via `df -h /`.
