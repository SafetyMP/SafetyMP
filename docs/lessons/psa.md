# Two project leads, one client promise

Professional Service Automation · Fictional case · [Try the decision](https://safetymp.github.io/Professional-Service-Automation/) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

At 8 a.m. Friday, the client accepts half of a $60,000 project. At 10, the client corrects that figure to 35%. Jo has a $6,000 draft based on an earlier sign-off. Sam has $4,000 against the morning version. The firm has already issued $18,000. Each lead can explain the work. Who can explain the combined bill to the client?

The decision is when to bring the teams together. At eleven the client could be looking at a $7,000 excess. A blanket hold would make $3,000 of accepted work wait for another cycle. Meeting at ten gives the controller a third option.

A proportional split can still be wrong. Splitting the $3,000 in proportion to the original drafts gives Sam $1,200. He can substantiate only $1,100. Jo can substantiate $1,900. Until the leads compare their work, a correct total hides two errors. A spreadsheet and a meeting may be enough if everyone works from the same signed order.

The [original product scope](https://github.com/SafetyMP/Professional-Service-Automation/commit/276e44314a43a1fd27b691f161da22ff365731f9) covered everything from resource allocation to time approval. [Contract billing](https://github.com/SafetyMP/Professional-Service-Automation/commit/94ecd16bedd23a8f4bcb9c46bba83ae0a22db0ee) introduced a different question. A consultant can spend another week on a job without changing what the customer has accepted. The [September repositioning](https://github.com/SafetyMP/Professional-Service-Automation/commit/cc19fdc0e16aeff16c5a15ef7dcc1bcdb664ddb6) made timesheets one input to a larger investigation of how a firm turns work into billings.

Two later changes explain the tension. A [draft leaves approved time unbilled](https://github.com/SafetyMP/Professional-Service-Automation/commit/a3cf6674ad4fd72832167cafc9b5a68e510d1f98), yet [competing drafts must reserve capacity](https://github.com/SafetyMP/Professional-Service-Automation/commit/55fd00948112c95610dba01fb3847acaf7ee748b) so two people cannot spend the same allowance. A zero balance can hide a serious problem. The firm may have used exactly what the client approved, or it may have promised too much. The [corrected acceptance check](https://github.com/SafetyMP/Professional-Service-Automation/commit/e1f7287edccdd8e1580667ca674f02dd66988632) makes the difference visible.

[Microsoft’s project billing workflow](https://learn.microsoft.com/en-us/dynamics365/project-operations/proforma-invoicing/manage-proforma-invoice) already links fixed-price invoice lines to milestones and supports [corrections to confirmed invoices](https://learn.microsoft.com/en-us/dynamics365/project-operations/proforma-invoicing/revise-project-invoices). The opportunity here is to settle a disagreement across teams before an invoice reaches the client.

In the [redesigned Friday close](https://github.com/SafetyMP/Professional-Service-Automation/commit/ed9365795c2d345068dd76b61aaeeb4c93c04121), keeping both requests would exceed the corrected $21,000 ceiling by $7,000. Deferring everything leaves $3,000 potentially billable. Finance can propose $1,800 for Jo and $1,200 for Sam, then send each lead the exact revision to check against scope. In an already invoiced case, Finance must distinguish a [pending credit from a posted adjustment](https://github.com/SafetyMP/Professional-Service-Automation/commit/8b8e463b0337285dd8a52483a1b197fc440f89f0).

The controller can test this approach on prior corrections. Give two reviewers the same records, one using the usual process and one the shared register. Compare excess requests missed, valid work deferred and time to agree on replacements. If fewer errors come only through blanket deferral, the proposal has failed. The synthetic worksheet changes no invoices. Its split proves arithmetic fit and leaves commercial judgment with the owners.

## Technical breakdown

The register stores money in integer cents. For WD-14, approval A3 covers 35% of $60,000. Subtracting the $18,000 already invoiced leaves $3,000 for the two replacement drafts. The planner checks the revision and both draft IDs, then calculates each owner’s deferral without altering the original reservations.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/Professional-Service-Automation/)**

Choose **Send both drafts**. Compare the client response with **Hold both drafts** and **Review together**. Ask Jo and Sam about scope. Match the confirmed work and compare the draft order with the signed one. In **Technical**, reduce approval by one basis point, or 0.01 percentage points. The same split is $6 over. Restore approval and check that the Finance handoff survives.

<details>
<summary>Can Finance send any two drafts that add to $3,000?</summary>

The $1,800 and $1,200 split fits the total. In the exercise Sam can substantiate only $1,100. Jo can support $1,900. The signed order reference and scope still matter after the totals agree.

</details>

**What this check establishes**

The calculation verifies headroom. Finance and both owners must confirm which work the agreement covers. No invoice is posted.

[Implementation](https://github.com/SafetyMP/Professional-Service-Automation/blob/d4c6d564b4951890f8ea3d6d3003ad9d8e0458a7/lib/billing/review-register.ts) · [Regression test](https://github.com/SafetyMP/Professional-Service-Automation/blob/d4c6d564b4951890f8ea3d6d3003ad9d8e0458a7/tests/rebill-plan.test.ts) · [Example register](https://github.com/SafetyMP/Professional-Service-Automation/blob/d4c6d564b4951890f8ea3d6d3003ad9d8e0458a7/src/app/case/queue/register.json) · [Client response](https://github.com/SafetyMP/Professional-Service-Automation/blob/d4c6d564b4951890f8ea3d6d3003ad9d8e0458a7/src/app/case/plan/rebill-plan.tsx) · [Controller exercise test](https://github.com/SafetyMP/Professional-Service-Automation/blob/d4c6d564b4951890f8ea3d6d3003ad9d8e0458a7/e2e/rebill-plan.spec.ts)
