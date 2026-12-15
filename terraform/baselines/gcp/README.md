# GCP Security Services Baseline (Lab 5.4)

Project-level GCP security baseline on `cgep-lab-ao-2026` focusing on identity-first federation, preventive policy design, and explicit Data Access audit logging.

## Control Posture & Design Notes

* **Org Policy (Preventive Controls — Designed in Code, Not Applied):** `org_policy.tf` defines `storage.uniformBucketLevelAccess` (CM-6), `iam.disableServiceAccountKeyCreation` (AC-2), and `compute.requireOsLogin` (AC-3) with `enable = "TRUE"`. Because `cgep-lab-ao-2026` is a standalone project with no GCP Organization above it, `enable_org_policy` was set to `false` during apply/destroy—recorded as a preventive control designed in code and not applied due to the absence of an Organization hierarchy.
* **Workload Identity Federation (Keyless OIDC):** `wif.tf` provisions the `github-actions` pool and `github` OIDC provider bound strictly via `attribute_condition` to `anthony-oteri/cgep-labs`, impersonating `cgep-grc-gate-sa@cgep-lab-ao-2026.iam.gserviceaccount.com` (`roles/viewer`) without storing service-account JSON keys.
* **Data Access Audit Logs (AU-2):** Data Access audit logs are **off by default** in GCP—one of the most common audit findings when teams assume administrative/activity logs cover data plane reads and writes. `audit_logs.tf` explicitly enables `DATA_READ`, `DATA_WRITE`, and `ADMIN_READ` for `storage.googleapis.com`, `cloudkms.googleapis.com`, and `iam.googleapis.com`, with evidence captured in `evidence/lab-5-4/iam-policy.json`.

## Evidence & Workflow

* IAM audit log evidence: `evidence/lab-5-4/iam-policy.json`
* GitHub Actions WIF demo workflow: `.github/workflows/gcp-wif-demo.yml`
