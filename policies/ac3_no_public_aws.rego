package compliance.ac3_aws

import rego.v1

required_flags := {
	"block_public_acls",
	"block_public_policy",
	"ignore_public_acls",
	"restrict_public_buckets",
}

deny contains msg if {
	some rc in input.resource_changes
	rc.type == "aws_s3_bucket_public_access_block"
	rc.change.actions[_] in {"create", "update"}
	after := rc.change.after
	some flag in required_flags
	after[flag] != true
	msg := sprintf("AC-3 (AWS): Public access block '%s' must set '%s' to true", [rc.address, flag])
}
