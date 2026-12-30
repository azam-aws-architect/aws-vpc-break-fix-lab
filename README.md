<<<<<<< HEAD
# aws-vpc-break-fix-lab
=======
# Broken VPC Break-and-Fix Lab

Hands-on AWS networking troubleshooting drill with a read-only diagnostic script and a 1-page RCA postmortem.

- **Diagnostic Script:** `scripts/vpc_diag.sh` (read-only `describe-*` checks only)
- **Postmortem:** `rca-postmortem.md`

## Usage
```bash
chmod +x scripts/vpc_diag.sh
AWS_REGION=us-east-1 ./scripts/vpc_diag.sh vpc-xxxxxxxx
>>>>>>> Add VPC break-and-fix lab
