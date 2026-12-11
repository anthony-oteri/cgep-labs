# METADATA
# title: CGE-P Policy-as-Code CI Gate
# description: "Aggregates SC-28, AC-3, and CM-6 policy violations into a single CI pass/fail decision."
package compliance.gate

import rego.v1
import data.compliance.sc28
import data.compliance.ac3
import data.compliance.cm6

violations := sort([msg |
	some msg in (sc28.deny | ac3.deny | cm6.deny)
])

total_violations := count(violations)

passed if {
	total_violations == 0
}

default passed := false

result := {
	"passed": passed,
	"total_violations": total_violations,
	"violations": violations,
}
