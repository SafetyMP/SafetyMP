# Three messages and one call the next shift can skip

Asclepius · Fictional case · [Try the decision](https://safetymp.github.io/Asclepius/) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

At 10:16, Cedar tells Willow Teaching Clinic that Maya’s appointment is scheduled. At 10:24 a signed report arrives, with the right name and the wrong referral. At 15:40 a second signed letter cites the current request. Maya never attended.

Clearing names from the call list can look like progress. A supervisor needs to know whether staff can recognize the right letter on a case they have never seen.

Which message lets the coordinator take a call off tomorrow’s list? In this fictional shift, the last letter satisfies the exercise’s receipt rule. The clinician still owns follow-up. Filing the morning letter would hide an unanswered request. Waiting for a completed visit would leave someone chasing a document already on file.

The [2026 CMS referral measure](https://ecqi.healthit.gov/sites/default/files/ecqm/measures/CMS50-v14.0.000-QDM.html) illustrates why receipt deserves separate attention. Its definition specifies report content. The exercise uses a simpler teaching rule. Recording the final letter here establishes neither eligibility under that measure nor delivery of care.

## From software architecture to supervision

[July’s reference implementation](https://github.com/SafetyMP/Asclepius/commit/1b814b9f7b6e168a92b384a014b721f546d331c4) began with a broad technical ambition to model healthcare records. The [September teaching decision](https://github.com/SafetyMP/Asclepius/commit/7c7d4f5e23e709d04500d3e173473ecd8b334819) narrowed the audience. [November’s referral study](https://github.com/SafetyMP/Asclepius/commit/1620e913e94df14b9f94807ae3736b702febe84e) gave the learner two records to reconcile, then [added consequences for the next shift](https://github.com/SafetyMP/Asclepius/commit/70550b774aa13d4fcffa5a6f8a3b0f3a9a8ba55b). A valid record by itself could still lead to the wrong call.

December added [seven separate practice cases](https://github.com/SafetyMP/Asclepius/commit/1c12c83dbeb3ea934d7f8fdd0f0eb5c8d67aa3e1), [comparison on questions both groups answered](https://github.com/SafetyMP/Asclepius/commit/8f8ab934e504923ca87f54c98a80d33dea09a786) and a [three-message shift with a printable coaching note](https://github.com/SafetyMP/Asclepius/commit/815cbc02ea4838c528201da56d5164786e5e32cf). In one constructed comparison, both groups get 12 of 14 cases right. One records two unsupported receipts. The other overlooks two valid reports. They need different coaching.

## What an operations director can test

Teams should be able to explain why they trust a record. The training lead can put that idea to work by asking new coordinators which request a letter resolves and who acts next.

Compare equal training time with the simulator and a paper guide. Later, score fresh fictional cases without telling reviewers which method each learner used. Count each error separately and track mentor minutes. Retain the guide if practice fails to reduce errors without shifting mistakes or adding mentor time. The public examples provide no evidence of training effectiveness.

## Technical breakdown

The shift combines the document type, the full referral reference and the coordinator’s choice. A decision table generated from a Lean model separates a scheduling message, a report about another referral and a qualifying report for the current request. It distinguishes recording a receipt from clinical follow-up.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/Asclepius/)**

In **Technical · Test the filing rule**, change the message to a consultant report. Then change the request it identifies. Watch the filing decision change. Restore the message, finish Maya’s shift and try Nora’s two letters before choosing how to supervise the next intake.

<details>
<summary>If a visit fell through, must the coordinator keep calling for a report?</summary>

A matching written reply can describe a missed visit. Recording receipt stops the search for that letter. The clinician still owns the next step with the patient.

</details>

**What this check establishes**

This is an educational rule for the supplied documents. It cannot determine clinical adequacy, completed care or real delivery.

[Implementation](https://github.com/SafetyMP/Asclepius/blob/f13eaf8bcee06cf92d77263966dcf8c5b8514374/web/src/app/referral-review/shift.tsx) · [Regression test](https://github.com/SafetyMP/Asclepius/blob/f13eaf8bcee06cf92d77263966dcf8c5b8514374/web/tests/e2e/shift-practice.spec.ts) · [Filing rule in Lean](https://github.com/SafetyMP/Asclepius/blob/f13eaf8bcee06cf92d77263966dcf8c5b8514374/web/formal/Filing.lean)
