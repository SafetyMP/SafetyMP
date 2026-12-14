# The repair is finished. What should the next shift check?

Autonomous EHS · Fictional case · [Try the decision](https://safetymp.github.io/Autonomous-EHS-Management/) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

At 6 p.m. in the fictional shift exercise, maintenance has completed the repair after a near miss. Two names are on the conveyor review. Lee observed the line with cartons moving. Jo’s earlier report describes an idle line. Asking both crews to repeat their work wastes Lee’s time. Sending both reports onward leaves the reviewer without a night-shift account of the condition under review.

The fastest way to fill a shift log is to count signatures. The coordinator has a different job. Find out which observation is still missing and keep a named owner on the concern until someone resolves it.

The broader business problem is how a company knows whether a fix worked across its operations. The [first working console](https://github.com/SafetyMP/Autonomous-EHS-Management/commit/815919ceb338acca798aed13297b52e18e8e82cf) brought incidents, corrective actions, audits, documents and training into an organization’s own system. [Roster and training integrations](https://github.com/SafetyMP/Autonomous-EHS-Management/commit/86b2c0f880138dd8a2857ca4e32006d5655a6c47) extended that ambition across companies. A [later change](https://github.com/SafetyMP/Autonomous-EHS-Management/commit/46a80db43a9380d10ce7d8679b354f81b4bac298) made accountability explicit. People own follow-up and decide whether to close work. Software can help them find what remains unresolved.

Two common measures can mislead a manager at shift change. [Separating installation from effectiveness](https://github.com/SafetyMP/Autonomous-EHS-Management/commit/abc8421026d5f41e499d35d964a61654f99039e1) exposed a weakness in counting completed tasks. [Retaining each observation with its original conditions](https://github.com/SafetyMP/Autonomous-EHS-Management/commit/e13afdcf264d82edaf8fea67e56a9531b941c131) exposed another in counting signatures. [OSHA recommends planning how to evaluate controls after installation](https://www.osha.gov/safety-management/hazard-prevention). [Britain’s Health and Safety Executive](https://www.hse.gov.uk/humanfactors/topics/shift-handover.htm) emphasizes what incoming staff need to know.

At 8:40 p.m. Jo’s new account arrives. Alex can review both reports. At 9:42 p.m. Sam questions the line number. The next call belongs with Val, the supervisor who can reconcile the log. The [application checks again at the moment of saving](https://github.com/SafetyMP/Autonomous-EHS-Management/commit/71a66f9239455a7c691df955dc50911e86b4db29), preserving Alex’s draft when a later entry changes the record. The [redesigned shift desk](https://github.com/SafetyMP/Autonomous-EHS-Management/commit/1dd0fbca4d00b243e3b4df71fbe356927a7c0715) lets a manager compare all three decisions. In this fictional sequence, always asking both crews generates five extra requests and still leaves the disputed log unassigned.

**Test whether the right person gets the next question.** Replay the same completed cases in the current tracker and the console. Count missed concerns, duplicate requests and staff minutes. Keep the tracker if it performs as well at lower cost. The application permits verification without a shift record. A current record cannot establish that equipment is safe, and the exercise measures no reduction in injuries.

## Technical breakdown

Each stage reads only the observations available at that time. The exercise keeps the proposed call separate from the incoming records. It compares the next person needed with the people contacted and counts missed follow-ups and duplicate requests separately.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/Autonomous-EHS-Management/)**

Ask the night crew, send both observations to Alex and ask Val about the dispute. Try a response for the wrong entry before resolving the current one. Request a fresh review. In **Technical**, compare an earlier draft with the latest entry count. Return to the shift and compare the cost of handling 600 and 1,200 reviews.

<details>
<summary>Could the supervisor simply add a second signature?</summary>

A second name does not establish what either crew observed under load. A later challenge can also make a draft stale. The reviewer needs both the right observations and a current record.

</details>

**What this check establishes**

The exercise scores handoff choices. The application’s separate verification workflow checks for later changes when a reviewer saves. Neither test establishes that the equipment is safe.

[Implementation](https://github.com/SafetyMP/Autonomous-EHS-Management/blob/be31c11fb2ba60d18b078f9b7d96409606c2f0d9/demo/shift-desk.js) · [Regression test](https://github.com/SafetyMP/Autonomous-EHS-Management/blob/be31c11fb2ba60d18b078f9b7d96409606c2f0d9/tests/demo-pages/desk.spec.ts) · [Observation checks](https://github.com/SafetyMP/Autonomous-EHS-Management/blob/be31c11fb2ba60d18b078f9b7d96409606c2f0d9/demo/revision-review.mjs)
