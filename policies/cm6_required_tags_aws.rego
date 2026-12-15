package compliance.cm6_aws

import rego.v1

required_tags := {"environment", "owner"}

tagged_aws_types := {
	"aws_s3_bucket",
	"aws_kms_key",
	"aws_iam_role",
}

deny contains msg if {
	some rc in input.resource_changes
	rc.type in tagged_aws_types
	rc.change.actions[_] in {"create", "update"}
	after := rc.change.after
	tags := object.get(after, "tags", {})
	some tag in required_tags
	val := object.get(tags, tag, "")
	trim_space(val) == ""
	msg := sprintf("CM-6 (AWS): Resource '%s' is missing required non-empty tag '%s'", [rc.address, tag])
}
