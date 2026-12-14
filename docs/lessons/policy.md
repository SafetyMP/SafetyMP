# Eight minutes after withdrawal

healthcare-policy · Fictional case · [Try the decision](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

The director promised two offices a new rule by Monday. East can update today. West’s next scheduled software change is Friday. Can the director give both offices the same rule without waiting for both software teams?

Publish it once, then check the offices. West still has the previous version. A second attempt can close the four-day gap in this rehearsal. The value of a shared release depends on who finds and resolves a missed update. Announcing success too early leaves staff working under different rules.

Now take a separate call. Anna withdrew her own permission for research at 09:00. At 09:08 a request was refused. She wants to know what happened in between. Even if every office adopted the right rule, you would still need to check what each service knew about her choice and what it actually returned.

In the fictional shift file, the records service returned three details at 09:04. The later denial is accurate. Reporting only that denial would conceal the very event Anna asked about. Two offices also received copies before 09:00. Someone must ask each office what happened to its copy.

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

**[Run the interactive check](https://safetymp.github.io/Healthcare-Data-Exchange/#operator)**

Compare **Update separately** with **Publish once**. Check both offices and retry West before announcing completion. Follow Anna’s withdrawal. In File C, open **Technical** and add a matching refusal with no details. Change the trial to return one field. A denial now warrants investigation. Reset, return to File D and assign follow-up for each earlier copy.

<details>
<summary>Would the latest refusal be enough to close the inquiry?</summary>

At 09:08 this request was refused. At 09:04 three details had already been released. Someone must investigate the earlier response and ask both offices what happened to copies they already held.

</details>

**What this check establishes**

A matching publication confirms a file set at a revision. Each receiver needs its own activation and request history before anyone can conclude when a change took effect.

[Implementation](https://github.com/SafetyMP/healthcare-policy/blob/5054755a8aa7e29a26caad43c04518fb621cc958/scripts/check-mirror-governance.sh) · [Regression test](https://github.com/SafetyMP/healthcare-policy/blob/5054755a8aa7e29a26caad43c04518fb621cc958/scripts/test-canonical-publication.sh) · [Publication contract](https://github.com/SafetyMP/healthcare-policy/blob/5054755a8aa7e29a26caad43c04518fb621cc958/formal/Publication.lean) · [Rule rehearsal](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/ddae07db6f4de994a9bda8a4a76a8eb7d88297de/web/src/components/clinical/operator-timeline.tsx) · [Rehearsal test](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/ddae07db6f4de994a9bda8a4a76a8eb7d88297de/web/tests/e2e/operator.spec.ts)
