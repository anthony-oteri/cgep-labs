package compliance.gate_test

import rego.v1
import data.compliance.gate

compliant_plan := {"planned_values": {"root_module": {"resources": [{
	"address": "google_storage_bucket.good",
	"type": "google_storage_bucket",
	"values": {
		"uniform_bucket_level_access": true,
		"public_access_prevention": "enforced",
		"encryption": [{"default_kms_key_name": "projects/p/locations/us/keyRings/r/cryptoKeys/k"}],
		"labels": {
			"project": "cgep",
			"environment": "dev",
			"managed_by": "terraform",
			"compliance_scope": "nist-800-53",
		},
	},
}]}}}

noncompliant_plan := {"planned_values": {"root_module": {"resources": [{
	"address": "google_storage_bucket.bad",
	"type": "google_storage_bucket",
	"values": {
		"uniform_bucket_level_access": false,
		"public_access_prevention": "inherited",
	},
}]}}}

test_gate_passes_compliant_plan if {
	res := gate.result with input as compliant_plan
	res.passed == true
	res.total_violations == 0
}

test_gate_blocks_noncompliant_plan if {
	res := gate.result with input as noncompliant_plan
	res.passed == false
	res.total_violations == 3
}
