# CGE-P Compliance Policies (Rego)

Plan-only OPA / Rego v1 policies evaluating Terraform plan JSON against NIST SP 800-53 controls across GCP and AWS variants.

| Policy File | Cloud / Target | Control ID | Severity | One-Line Remediation |
| --- | --- | --- | --- | --- |
| policies/sc28_encryption.rego | GCP | SC-28 | high | Add an encryption block with default_kms_key_name referencing a KMS crypto key. |
| policies/sc28_encryption_aws.rego | AWS | SC-28 | high | Add an aws_s3_bucket_server_side_encryption_configuration resource referencing the bucket. |
| policies/ac3_no_public.rego | GCP | AC-3 | critical | Enforce uniform_bucket_level_access=true and public_access_prevention="enforced", and restrict 0.0.0.0/0 or * on ports 22 and 3389. |
| policies/ac3_no_public_aws.rego | AWS | AC-3 | critical | Add an aws_s3_bucket_public_access_block resource referencing the bucket with all four public access flags set to true. |
| policies/cm6_required_tags.rego | GCP | CM-6 | medium | Add required labels: project, environment, managed_by, and compliance_scope. |
| policies/cm6_required_tags_aws.rego | AWS | CM-6 | medium | Add required lowercase tags (`environment` and `owner`) via `tags`. |
