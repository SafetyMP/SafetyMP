# Eight minutes after withdrawal

healthcare-policy · Fictional case · [Try the decision](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) · [Technical breakdown](#technical-breakdown) · [All stories](README.md)

At 09:00 Anna withdraws permission for research. At 09:08 the gateway refuses a request from the study team. The privacy officer wants to call Anna back. What can the operator say about the eight minutes in between?

In the fictional shift file, the gateway returned three fields at 09:04. The later denial is accurate. Reporting only that denial would conceal the very event Anna asked about. Two offices also received copies before 09:00. Someone must ask each office what happened to its copy.

Timing matters. [Article 7(3) of the EU General Data Protection Regulation](https://eur-lex.europa.eu/eli/reg/2016/679/) distinguishes withdrawal from the lawfulness of earlier processing based on consent. This exercise leaves legal determinations to the responsible organization.

## Why keep a separate repository?

The [original July mirror](https://github.com/SafetyMP/healthcare-policy/commit/5f3a84502cd5e8e9d06ca4e8a476ef1b523a8da4) separated distribution of access rules from the changing consent records those rules consult. [September’s ownership agreement](https://github.com/SafetyMP/healthcare-policy/commit/2374ed95e6c21d104475b9132027a7d5b5da59f4) kept rule changes and tests in Healthcare Data Exchange. [November’s operator case](https://github.com/SafetyMP/healthcare-policy/commit/52427950be54b47b226a382d97252c702caa54a2) brought that division of responsibility into a conversation with a privacy officer.

The history illustrates the distinction. [The exchange changed how it checks consent across purposes on October 11](https://github.com/SafetyMP/Healthcare-Data-Exchange/commit/e508cbcac634ea30c724ce5ceef6aed999995685). [The mirror published that same rule on December 13](https://github.com/SafetyMP/healthcare-policy/commit/448836b39b959188755bdadc838ee5a5bbb8077d). The files match exactly at those revisions. Those dates describe commits. They establish nothing about a running gateway or Anna’s fictional timeline.

[Publication verification](https://github.com/SafetyMP/healthcare-policy/commit/3fafc6f73f60fc4b5220491be1a1e06cb960ca5c) compares the files against the named source revision. [Open Policy Agent’s status interface](https://www.openpolicyagent.org/docs/management-status) can identify the last bundle activated at a receiver. Only matching request records can show what that gateway returned. The [current operator guide](https://github.com/SafetyMP/healthcare-policy/commit/f610ef1621f3730307ef332f608b7cc5b9a25880) separates these jobs.

## The management decision

Independent publication could reduce coordinated releases while keeping ownership clear. Let the release engineer verify the rule, the gateway operator reconstruct the interval and the privacy officer assign follow-up with recipients.

Compare independent publication with a joint release on matched test gateways. Count staff hours, unverified receivers and inquiries closed despite an earlier return. Keep the separate release process only if it saves effort without worsening either evidence gap. The mirror alone cannot measure propagation time or confirm deletion.

## Technical breakdown

The mirror compares the named policy files with a pinned revision of Healthcare Data Exchange. The verification script passes the observed publication to a Lean checker. File membership matters. Adding an empty file can leave a hash over concatenated bytes unchanged while changing the published set.

**Reproduce the decision**

The regression test adds an empty file in an isolated copy. The comparison must reject it. Separately, reveal the 09:04 response in the operator case and compare it with the 09:08 refusal.

**What this check establishes**

A matching publication confirms a file set at a revision. Each receiver needs its own activation and request history before anyone can conclude when a change took effect.

[Implementation](https://github.com/SafetyMP/healthcare-policy/blob/58c8194aea7f34bde5090bb057c1ab83807dc9cc/scripts/check-mirror-governance.sh) · [Regression test](https://github.com/SafetyMP/healthcare-policy/blob/58c8194aea7f34bde5090bb057c1ab83807dc9cc/scripts/test-canonical-publication.sh) · [Publication contract](https://github.com/SafetyMP/healthcare-policy/blob/58c8194aea7f34bde5090bb057c1ab83807dc9cc/formal/Publication.lean)
