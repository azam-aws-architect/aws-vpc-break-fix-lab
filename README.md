# Broken VPC Break-and-Fix Lab

Hands-on AWS networking troubleshooting drill with a read-only diagnostic script and a 1-page RCA postmortem.

- **Diagnostic Script:** `scripts/vpc_diag.sh` (read-only `describe-*` checks only)
- **Postmortem:** `rca-postmortem.md`

## Usage
```bash
chmod +x scripts/vpc_diag.sh
AWS_REGION=us-east-1 ./scripts/vpc_diag.sh vpc-xxxxxxxx
# Broken VPC Break-and-Fix Lab

Hands-on AWS networking troubleshooting lab featuring a **read-only diagnostic script** and a **1-page RCA postmortem**.

This project simulates a real-world private subnet outbound connectivity failure, walks through diagnosing it safely with read-only AWS CLI checks, and documents the root cause and remediation steps.

## Repository Structure

```text
aws-vpc-break-fix-lab/
├── README.md
├── rca-postmortem.md
└── scripts/
    └── vpc_diag.sh
