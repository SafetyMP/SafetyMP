# Two crews, one job and a disputed release

FidusGate · Fictional case · [Try the decision](https://safetymp.github.io/FidusGate/#/case) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

Two crews are heading to the same customer. A dispatcher catches the booking error by phone. Tonight’s software update could prevent a repeat, but it also changes the permissions of the AI assistant that helps write software. A teammate says the assistant had permission to change those rules. The signed record says the request was denied.

Dispatchers can call both crews today. A scheduling fix could save that work tomorrow. The release lead needs a way to separate the useful change from a change to who has authority.

Maya owns the release. Waiting keeps dispatchers calling crews through another shift. Shipping could put a disputed change into service. Then a second reviewer approves the latest version. Has that settled the matter? What if an independent record shows the denied request actually ran?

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

Check the unrelated request and then FG-1048. In **Technical · Inspect signatures**, compare the forwarded copy with the original denial. Return to dispatch and choose a crew. Follow the timing through the call to the affected customer.

<details>
<summary>Does a denial establish that the assistant did nothing?</summary>

The decision records permission. A separate observation of execution can contradict it. Keep the rule change under review, investigate the records and ask for the scheduling change separately.

</details>

**What this check establishes**

The example reconstructs a fictional request. A denial alone cannot establish what ran, and evidence that something ran cannot identify its author without further records.

[Implementation](https://github.com/SafetyMP/FidusGate/blob/edc52b5a6680a24bc951d16e0d0ab76a980102fb/apps/admin-dashboard/src/demo/release-review/review.ts) · [Regression test](https://github.com/SafetyMP/FidusGate/blob/edc52b5a6680a24bc951d16e0d0ab76a980102fb/apps/admin-dashboard/src/demo/release-review/BusinessCase.test.tsx) · [Case inputs](https://github.com/SafetyMP/FidusGate/blob/edc52b5a6680a24bc951d16e0d0ab76a980102fb/apps/admin-dashboard/src/demo/release-review/maya.ts)
