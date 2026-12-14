# Two crews, one job and a disputed release

FidusGate · Fictional case · [Try the decision](https://safetymp.github.io/FidusGate/#/case) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

Two crews are heading to the same customer. A dispatcher catches the booking error by phone. Tonight’s software update could prevent a repeat, but it also changes the permissions of the AI assistant that helps write software. A teammate says the assistant had permission to change those rules. Maya can check that claim against the original decision and an independent account of what happened.

Maya can ask for the scheduling fix on its own and give responsibility for the disputed change to an investigator. Holding everything could delay a useful fix. Letting the two changes travel together could give the assistant authority nobody approved.

Try again at eight the next morning. If the scheduling fix comes back alone with an independent review of that exact change, Maya can consider it. Yesterday’s approval of a different proposal leaves her without that option. Either way, someone still has to investigate the disputed action. Measure how long it takes to put that question in qualified hands. Track the effect on late visits separately.

## The evidence that changed the product

The [original VeritasAudit design](https://github.com/SafetyMP/FidusGate/commit/f3d480c8ca2a3e8cc33c72aa4788be06369b14c7) proposed broad control over AI-assisted development. [September’s narrower proposition](https://github.com/SafetyMP/FidusGate/commit/26860fdfff40c3dc9be05fedf528f4151ffb49d1) centered on signed decisions but treated a missing receipt as evidence that nothing happened. [October’s correction](https://github.com/SafetyMP/FidusGate/commit/a7a63eb361f680af3557cb9a836d08d31575280f) acknowledged that the gateway sees only calls sent through it. December [preserved the original decision separately from later policy checks](https://github.com/SafetyMP/FidusGate/commit/55f95ff3859b28d878d278a612e5fc7bc22c2f79). A credible record can answer one question and leave another open.

A business should be able to challenge an automated action and reconstruct who had authority at the time. A signature gives the investigator a starting point. The operating value comes from assigning each unresolved question to someone who can answer it.

[GitHub can dismiss approvals after a change](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches). [Open Policy Agent logs policy queries](https://www.openpolicyagent.org/docs/management-decision-logs). The release lead needs to connect those records with independent observations. Maya checks that the reviewer approved this exact version. Engineering matches the request to the execution record. Platform security investigates [a denial paired with observed execution](https://github.com/SafetyMP/FidusGate/commit/a46ba73f84006c7a6e9f661e82a77a3be4b8b16c). Establishing who edited the file requires a separate link. Dispatch keeps checking for duplicate bookings until a fix is in use.

## A decision for the sponsor

Give reviewers the same fictional disputes with and without the structured handoff. Count unsupported accusations, missed contradictions and time to assign the right owner. Drop the pilot if reviewers get faster by overlooking contradictions. This exercise provides no measured labor savings, proof of authorship or permission to ship.

## Technical breakdown

The reviewer matches the repository, change number, revision, path and request ID. A review of an earlier revision cannot cover the new one. The permission decision and the execution journal answer separate questions. A matching action after denial calls for investigation.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/FidusGate/#/case)**

Hold both changes. Compare the unrelated request with FG-1048. Check the current review and the separate record of what happened. Try **Separate the decisions**, then vary the morning proposal. Assign the investigation. In **Technical · Inspect signatures**, compare the forwarded copy with the original denial. Return to dispatch. Which customer needs a call?

<details>
<summary>Does a denial establish that the assistant did nothing?</summary>

The decision records permission. A separate observation of execution can contradict it. Keep the rule change under review, investigate the records and ask for the scheduling change separately.

</details>

**What this check establishes**

The example reconstructs a fictional request. A denial alone cannot establish what ran, and evidence that something ran cannot identify its author without further records.

[Implementation](https://github.com/SafetyMP/FidusGate/blob/8a0a26a5697c97d8e36319c5a88c30ad625744ac/apps/admin-dashboard/src/demo/release-review/review.ts) · [Regression test](https://github.com/SafetyMP/FidusGate/blob/8a0a26a5697c97d8e36319c5a88c30ad625744ac/apps/admin-dashboard/src/demo/release-review/BusinessCase.test.tsx) · [Case inputs](https://github.com/SafetyMP/FidusGate/blob/8a0a26a5697c97d8e36319c5a88c30ad625744ac/apps/admin-dashboard/src/demo/release-review/maya.ts) · [Morning decision](https://github.com/SafetyMP/FidusGate/blob/8a0a26a5697c97d8e36319c5a88c30ad625744ac/apps/admin-dashboard/src/demo/release-review/DecisionReplay.tsx)
