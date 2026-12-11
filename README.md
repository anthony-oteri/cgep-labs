
## Lab 3.4: Automated Policy-as-Code Gate in CI/CD

- **Aggregated Gate (`policies/gate.rego` & `policies/tests/gate_test.rego`):** Combines `SC-28`, `AC-3`, and `CM-6` policy denials into a single `data.compliance.gate.result` decision (`passed`, `total_violations`, `violations`) covered by Rego unit tests.
- **GitHub Actions Workflow (`.github/workflows/policy-gate.yml`):** Runs `opa test -v policies/` and evaluates Terraform plans on pull requests touching `terraform/**`, `policies/**`, or the workflow file, publishing a Markdown summary to `$GITHUB_STEP_SUMMARY` and failing non-zero when violations exist.
- **Audit Evidence (`evidence/lab-3-4/`):** Captures both blocked (`gate-eval-noncompliant.json`, 4 violations) and allowed (`gate-eval-compliant.json`, 0 violations) gate evaluations.
