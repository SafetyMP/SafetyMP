# The $49 decision that could interrupt every payment

CorpOS · Fictional case · [Try the decision](https://safetymp.github.io/CorpOS/) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

Ada calls again. Her $49 credit still hasn’t appeared. The company’s own ledger says the refund is settled. Finance asks Operations to investigate, and someone proposes restarting the billing service. That would put every customer’s payments in play. Alice voted yes before leaving for the day. Dana took her place. Now Bob votes yes. As operations director, do you let the restart proceed?

Start with the complaint that brought everyone together. If billing is healthy, a restart could disrupt every customer and still leave Ada waiting. If failures are spreading, tracing only her credit misses the wider problem.

In this fictional case, a manager can block the restart. Try removing that block. The original staff list gives you two votes. The current roster gives you one. Dana inherited a responsibility. Should she also inherit Alice’s judgment?

## What changed in the company

The [first runtime](https://github.com/SafetyMP/CorpOS/commit/4937bb2b84450a47e1213e401fbf7a1d0df76f69) coordinated agents, spending and approvals. June’s [one-click demonstration](https://github.com/SafetyMP/CorpOS/commit/f0ce355b90e5b9879c5761c07fe30f65c04bfb42) automatically approved every request so visitors could watch the work finish. For an executive, that concealed the most important decision in the room.

[July changed the default](https://github.com/SafetyMP/CorpOS/commit/4529f86dbb56a0d2ca45a38bf7e0b526e9fda2e5). [September described a simulated firm](https://github.com/SafetyMP/CorpOS/commit/50f8d8134fc00a08e64887e155488ece3ddd792a) in which people handle exceptions. December’s [owner checks](https://github.com/SafetyMP/CorpOS/commit/35be669e93dd2458350e03330be254247ceb01d9) count one eligible person once, even when several accounts represent that person. A company should be able to delegate routine work while retaining a practical way to withdraw authority midstream.

That changes the handoff. Support owes Ada a follow-up. Finance traces the original credit before issuing another. Operations checks service health and seeks a fresh vote if a restart is justified. The incoming lead acknowledges both open questions. [Stripe describes how a refund can fail downstream](https://docs.stripe.com/refunds), and [Google’s incident handbook](https://sre.google/sre-book/managing-incidents/) calls for explicit transfer of command. Neither source prescribes CorpOS’s voting rule.

## Would you fund a change?

Across [288 deliberately constructed histories](https://github.com/SafetyMP/CorpOS/commit/6ceb577180768e84f11b2bfe33db59d9bf7127ba), the original staff list approves 120 requests prematurely. Stops prevent 60 from running. Pausing everything delays 36 runs that could proceed. These counts reflect the chosen policy and test mix. They estimate neither outage frequency nor losses.

Ask Engineering to replay the same cases through your approval service. Then compare both rules on past shift changes against independent decisions by duty leads. If rechecking owners fails to reduce unauthorized restarts or adds unacceptable delay to valid recovery, reconsider the rule before deployment.

## Technical breakdown

The model applies the original roster, a blanket pause and the current roster to the same 288 combinations of votes, staffing changes and manager stops. It counts premature approvals separately from restarts that proceed. A manager’s stop can intervene between those events.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/CorpOS/)**

Trace Ada’s credit under Report A. Brief the next shift, switch to Report B and see who owns the 18 failures in 100 attempts. Return to billing and propose a restart. Compare two accounts owned by the same person with two independent voters. Select B018 and open **Technical check**. Clear the manager’s stop in the trial, then use the same person’s second account. Restore the original votes and return to the shift before answering Ada.

<details>
<summary>Can Support close Ada’s case once billing has recovered?</summary>

Service readings describe the shared system. A separate record has to confirm Ada’s credit. A lead can keep watching billing while Support traces one missing payment.

</details>

**What this check establishes**

These are comparisons against a defined policy. Independent execution records are necessary to establish whether a real service honored a stop.

[Implementation](https://github.com/SafetyMP/CorpOS/blob/2a1227ba8708eef599d59db8efdc66228131467e/packages/core/src/rollout.ts) · [Regression test](https://github.com/SafetyMP/CorpOS/blob/2a1227ba8708eef599d59db8efdc66228131467e/test/rollout.test.ts) · [Approval replay](https://github.com/SafetyMP/CorpOS/blob/2a1227ba8708eef599d59db8efdc66228131467e/packages/core/src/approval-replay.ts)
