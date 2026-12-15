# AWS Security Services Baseline (Lab 5.2)

Account-level AWS security baseline in `us-east-1` (`955530181678`) for continuous audit logging and posture findings.

## Control Mapping

- **AWS CloudTrail (`cgep-lab-mgmt` -> S3 bucket with AES256 & log-file validation):** **AU-2** (Event Logging), **AU-10** (Non-repudiation / log-file integrity validation), **AU-12** (Audit Generation).
- **AWS Security Hub (NIST 800-53 Rev 5 & AWS FSBP):** **RA-5** (Vulnerability / Misconfiguration Monitoring and Scanning), **SI-4** (System Monitoring).
- **AWS Config (optional / omitted):** **CM-2** (Baseline Configuration), **CM-6** (Configuration Settings), **CM-8** (System Component Inventory) — omitted in this run.

## Evidence & Cleanup

- Findings snapshot saved to `evidence/lab-5-2/security-hub-findings.json`.
- Destroy resources from `terraform/baselines/aws` via `terraform destroy -auto-approve` after capturing evidence to avoid ongoing Security Hub standard check charges.
