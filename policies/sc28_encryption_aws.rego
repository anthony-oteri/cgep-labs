package compliance.sc28_aws

import rego.v1

deny contains msg if {
	some rc in input.resource_changes
	rc.type == "aws_s3_bucket_server_side_encryption_configuration"
	rc.change.actions[_] in {"create", "update"}
	after := rc.change.after
	rules := after.rule
	not has_valid_sse(rules)
	msg := sprintf("SC-28 (AWS): S3 encryption configuration '%s' is missing valid server-side encryption (sse_algorithm)", [rc.address])
}

has_valid_sse(rules) if {
	some r in rules
	some enc in r.apply_server_side_encryption_by_default
	enc.sse_algorithm in {"aws:kms", "AES256"}
}
