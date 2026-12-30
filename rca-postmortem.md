# RCA Postmortem: Private Subnet Outbound Connectivity Failure

- **Date:** 2026-12-30
- **Severity:** SEV-2 (Simulated Lab)
- **Status:** Resolved

## Summary
Instances in a private subnet lost outbound internet/package connectivity after a simulated route/NACL misconfiguration.

## Impact
- Outbound HTTPS/TCP checks from the private test instance timed out.
- No customer-facing production impact; isolated lab VPC only.

## Root Cause
Missing or incorrect `0.0.0.0/0` route to the NAT Gateway on the private route table (or blocked ephemeral return ports on the associated NACL).

## Timeline
- **T+00m:** Fault injected in isolated VPC lab.
- **T+05m:** Executed read-only `scripts/vpc_diag.sh` to inspect routes, NACLs, and Security Groups.
- **T+10m:** Restored the route/NACL rule and re-verified connectivity.

## Action Items
- [ ] Add IaC/Terraform drift checks for route tables and NACLs.
- [ ] Enable VPC Flow Logs with an explicit retention policy.
- [ ] Tear down lab NAT Gateways/instances after verification to avoid idle spend.