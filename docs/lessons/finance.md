# What the CFO knew at 10:00

Financial Digital Twin · Fictional case · [Try the decision](https://safetymp.github.io/Financial-Digital-Twin-Compliance/) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

At 10:00, Northstar Bank’s CFO sees an €8 million gap. The bank expects €100 million in net outflows over 30 days of stress and has €92 million available. At 10:05 Treasury cuts the estimate to €92 million. Two minutes later another file says €110 million.

A forecast that refreshes faster can leave the next reviewer less certain. The test is whether Treasury can revise a figure without losing the basis for an earlier decision.

What should the CFO hear before arranging funding? Borrowing against the higher figure could add needless interest. Counting on the lower one could leave payments uncovered.

In the fictional funding meeting, both files say they replace the 10:00 estimate. The independent risk reviewer should withhold a revised figure and ask Treasury which forecast stands. Change one reference so the second update replaces the first. The amounts and arrival times stay identical. Now the records support reporting an €18 million gap. The original €8 million remains part of the meeting history.

## What the project learned to preserve

June’s [first working model](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/commit/5307051ba537da4fb7dbdeb3932c7e7d6a4f7d94) copied changes from a simulated bank into a running view. [Monitoring](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/commit/73ab58053948ea8e858aed69e018f0dd7bd24b15) and an [audit record](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/commit/9903e9f39e6143ff8a616e3cae3e3489de7369e3) followed. In October the team [narrowed its public claims](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/commit/33a839f58d0823e0e5e4a668f2af3ab4faa60971) to distinguish the working payment path from planned analytics and reporting.

The consequential change came when the [review history](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/commit/57bc21a8b9cce7a7ba787f2d33e27a15beab7c70) began carrying the evidence available at two different times and the person responsible for follow-up. The [forecast comparison](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/commit/89226fea6c2dbd566b723b91fded383bf3a4a562) exposes a limitation of a constantly refreshed dashboard. It can display the newest number while concealing a dispute about which number supersedes which.

## A test for the risk director

A useful twin lets a second reviewer reconstruct what the first reviewer could reasonably have known. Treasury resolves conflicting source records. Independent risk reopens the assessment when a supported revision arrives. The CFO retains the funding decision.

The Basel Committee emphasizes [reconciling risk reports with source data](https://www.bis.org/publications/201301-guidelines-principles-effective-risk-data-aggregation-and-risk-reporting.pdf#page=18) and treats [intraday liquidity separately](https://www.bis.org/publications/201304-standards-monitoring-tools-intraday-liquidity-management.pdf#page=7). This simplified exercise establishes neither regulatory compliance nor the ability to settle a payment today.

Give two teams equivalent cases in alternating order. Compare their usual spreadsheet with the in-browser review. Count unsupported figures, valid updates unnecessarily withheld and minutes to recover the original brief. A tool that merely makes reviewers withhold every number fails that test.

## Technical breakdown

The model keeps the meeting snapshot and a separate list of corrections. Each correction identifies the forecast it replaces through its supersedes field. Two competing replacements leave the current figure unresolved. A single supported sequence allows the reviewer to compute the positive difference between projected outflows and available funds.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/Financial-Digital-Twin-Compliance/)**

In the competing forecast case, choose €18m and ask the next reviewer to cite the 10:07 update. Open **Technical** and compare 10:00, 10:05 and 10:07. Coverage moves from 92% to 100% and then becomes unresolved. Return to the briefing and change which forecast the second update replaces. Try borrowing €18 million. Then test who can issue a correction and how many reviews would justify the investment.

<details>
<summary>Should the CFO always use the last arrival?</summary>

Two forecasts point to the original. Their order of arrival cannot decide which replaces the other. Once the later forecast explicitly replaces the first update, the €18 million gap has a defensible source. Preserve the original €8 million meeting record.

</details>

**What this check establishes**

This illustrates revision history for a synthetic stress forecast. The calculation cannot establish present settlement capacity or authorize a borrowing decision.

[Implementation](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/blob/c8ca14adf635198172ffd6bfb4202934eeab6a42/apps/governance-console/src/lib/funding-brief.ts) · [Regression test](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/blob/c8ca14adf635198172ffd6bfb4202934eeab6a42/apps/governance-console/src/lib/funding-brief.test.ts) · [Review logic](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/blob/c8ca14adf635198172ffd6bfb4202934eeab6a42/apps/governance-console/src/lib/treasury-review.ts)
