# OSCAL Artifacts (Lab 6.1)

Machine-readable NIST OSCAL models authored with `compliance-trestle` (`oscal-version: 1.2.1`) and aligned with the CGE-P capstone layout.

## Files & Control Mappings

* **Component Definition (`oscal/components/compliant-s3.json`):** Describes the `compliant-s3` Terraform module (`terraform/primitives/compliant-s3`), mapping NIST SP 800-53 Rev 5 controls `sc-28` (`aws_s3_bucket_server_side_encryption_configuration.primary`), `ac-3` (`aws_s3_bucket_public_access_block.primary`), `au-3` (`aws_s3_bucket_logging.primary`), and `cm-6` (`aws_s3_bucket_versioning.primary`) to evidence links pointing at signed pipeline bundles (`s3://EVIDENCE_VAULT/runs/LATEST/evidence-LATEST.tar.gz`) in the Lab 2.5 vault.
* **Profile (`oscal/profiles/cge-p-minimum.json`):** Selects `sc-28`, `ac-3`, `au-3`, and `cm-6` from the NIST SP 800-53 Rev 5 catalog (`cge-p-minimum`).
* **Validation Evidence (`evidence/lab-6-1/trestle-validate.txt`):** Captures `trestle validate` output for the component definition and profile.
