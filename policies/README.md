# CGE-P Compliance Policies (Rego)

Plan-only OPA / Rego v1 policies evaluating Terraform plan JSON against NIST SP 800-53 controls.

| Policy File | Control ID | Severity | One-Line Remediation |
| --- | --- | --- | --- |
| policies/sc28_encryption.rego | SC-28 | high | Add an encryption block with default_kms_key_name referencing a KMS crypto key. |
| policies/ac3_no_public.rego | AC-3 | critical | Enforce uniform_bucket_level_access=true and public_access_prevention="enforced", and restrict 0.0.0.0/0 or * on ports 22 and 3389. |
| policies/cm6_required_tags.rego | CM-6 | medium | Add required labels: project, environment, managed_by, and compliance_scope. |
