# Business case guide

[Start with the business story](lessons/README.md) · [Browse by team](../README.md) · [Plan a pilot](README.md) · [Earlier reviews](archive/)

[Which proposal would you fund?](lessons/README.md#would-you-fund-the-next-month) Start at the investment meeting or choose a role below. The scenarios are fictional. Each live demo includes a technical exercise. Change a fact there and inspect what the system uses to reach its decision. The written guides explain the implementation.

- [Customer operations](#answering-a-customer-about-a-shipment) · Commerce Reliability Kit
- [Procurement](#buying-parts-for-production) · Agentic Process Safety
- [Client services](#preparing-a-client-invoice) · Professional Service Automation
- [Treasury](#timing-payments-ahead-of-a-funding-meeting) · Financial Digital Twin
- [People operations](#checking-a-change-to-the-leave-portal) · HR ERP
- [Site operations](#handing-a-safety-repair-to-the-next-shift) · Autonomous EHS
- [Clinic administration](#tracking-a-specialists-reply) · Asclepius
- [Data stewardship](#choosing-what-a-study-team-may-receive) · Healthcare Data Exchange
- [Privacy operations](#verifying-a-withdrawal-at-the-gateway) · healthcare-policy
- [Operations leadership](#coordinating-a-customer-credit-across-teams) · CorpOS
- [Customer assurance](#answering-a-customer-about-release-approval) · SOC-2
- [Service delivery](#investigating-a-disputed-tool-decision) · FidusGate
- [Release engineering](#reviewing-a-changed-release-artifact) · Corporate/Site Harness (archived)

## Answering a customer about a shipment

**Customer operations** · [Commerce Reliability Kit](https://github.com/SafetyMP/commerce-reliability-kit)

Mina opens her café at six. Her order was for five lamps. The packing team says the carrier took three. An accurate shipping notice is useful only if someone calls her while she can still collect the missing pair.

You’re Jo. Decide when to return Mina’s call. Try letting it wait, then call back and decide which stock the shop can promise without breaking its word to another customer.

[Read the story · The price of an early promise](lessons/commerce.md) · [Technical breakdown](lessons/commerce.md#technical-breakdown)

**What to measure in a pilot**

Count false promises, missed callbacks and customers left waiting despite a complete order. Compare a better packing handoff with a change to the notices.

[Published demo](https://safetymp.github.io/commerce-reliability-kit/) · [Technical guide](https://github.com/SafetyMP/commerce-reliability-kit/blob/main/docs/guides/demo-guide.md) · [Opening screen](demo-previews/commerce-reliability-kit.jpg) · [Latest release](https://github.com/SafetyMP/commerce-reliability-kit/releases/latest)

## Buying parts for production

**Procurement** · [Agentic Process Safety](https://github.com/SafetyMP/Agentic-Process-Safety)

A buyer approved 24 bearings for Thursday. The supplier changed its price while an AI assistant was waiting to place the order. A new quote and a late order can each cost the plant money.

Try the same eleven orders under three rules. Then reserve stock and see whether the delay still threatens production. Would a check in the purchasing system do enough on its own?

[Read the story · The second between permission and purchase](lessons/aps.md) · [Technical breakdown](lessons/aps.md#technical-breakdown)

**What to measure in a pilot**

Track purchases on the wrong terms, valid orders that miss their need date and duplicate commitments. Compare the assistant with a buyer using the same rule.

[Published demo](https://safetymp.github.io/Agentic-Process-Safety/#/study) · [Technical guide](https://github.com/SafetyMP/Agentic-Process-Safety/blob/main/docs/reference/DISPATCH_BOUNDARY_EVALUATION.md) · [Opening screen](demo-previews/Agentic-Process-Safety.jpg) · [Latest release](https://github.com/SafetyMP/Agentic-Process-Safety/releases/latest)

## Preparing a client invoice

**Client services** · [Professional Service Automation](https://github.com/SafetyMP/Professional-Service-Automation)

An hour before billing, the client cuts the amount it will accept. Two project leads have $10,000 in drafts. Each lead can defend a draft. The client expects the firm to explain the total.

As controller, decide when the leads should compare their claims. See what the client would challenge if both drafts went out. Then see what the firm would delay by holding everything.

[Read the story · Two project leads, one client promise](lessons/psa.md) · [Technical breakdown](lessons/psa.md#technical-breakdown)

**What to measure in a pilot**

Compare joint review with the current spreadsheet. Count disputed dollars, accepted work held back and time to agree on a corrected bill. Measure collection separately.

[Published demo](https://safetymp.github.io/Professional-Service-Automation/) · [Technical guide](https://github.com/SafetyMP/Professional-Service-Automation/blob/main/docs/guides/rebilling.md) · [Opening screen](demo-previews/Professional-Service-Automation.jpg) · [Latest release](https://github.com/SafetyMP/Professional-Service-Automation/releases/latest)

## Timing payments ahead of a funding meeting

**Treasury** · [Financial Digital Twin](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance)

Treasury changes the same forecast twice. The CFO could borrow too much and pay needless interest, or too little and leave payments uncovered.

The bank keeps a working copy of its funding position. Go back to the meeting, then change which earlier forecast the last update replaces. Can another reviewer defend a different figure from the very same amounts?

[Read the story · What the CFO knew at 10:00](lessons/finance.md) · [Technical breakdown](lessons/finance.md#technical-breakdown)

**What to measure in a pilot**

Compare the working history with a checklist. Track unsupported figures, valid corrections held back and time to reconstruct the original decision. A funding gap is exposure, not savings.

[Published demo](https://safetymp.github.io/Financial-Digital-Twin-Compliance/) · [Technical guide](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/blob/main/docs/product/liquidity-correction.md) · [Opening screen](demo-previews/Financial-Digital-Twin-Compliance.jpg) · [Latest release](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/releases/latest)

## Checking a change to the leave portal

**People operations** · [HR ERP](https://github.com/SafetyMP/HR-ERP)

Alex wants to book a flight. The leave portal shows a balance dated four days in the future. The team usually checks one employee’s request before releasing an update.

Shorten the trip by a day. Now the trip fits, even with the wrong statement. Change the order of two managers’ responses and decide what else HR must test before the update goes live.

[Read the story · Before Alex books the flight](lessons/hr.md) · [Technical breakdown](lessons/hr.md#technical-breakdown)

**What to measure in a pilot**

Compare missed errors and unnecessary delays against the time reviewers spend. A pilot budget never approves a software change.

[Published demo](https://safetymp.github.io/HR-ERP/) · [Technical guide](https://github.com/SafetyMP/HR-ERP/blob/main/demo/README.md) · [Opening screen](demo-previews/HR-ERP.jpg) · [Latest release](https://github.com/SafetyMP/HR-ERP/releases/latest)

## Handing a safety repair to the next shift

**Site operations** · [Autonomous EHS](https://github.com/SafetyMP/Autonomous-EHS-Management)

Maintenance finished a repair. Two people signed the log, but one crew saw the line only while it was idle. Maya has one shift left to get the missing account.

Make the calls, then follow a late dispute through a fresh review. Change the number of reviews to see when the existing tracker costs less.

[Read the story · The repair is finished. What should the next shift check?](lessons/ehs.md) · [Technical breakdown](lessons/ehs.md#technical-breakdown)

**What to measure in a pilot**

Count repeated calls and concerns left without an owner. Time the work through the last review. Site staff retain responsibility for the actual repair.

[Published demo](https://safetymp.github.io/Autonomous-EHS-Management/) · [Technical guide](https://github.com/SafetyMP/Autonomous-EHS-Management/blob/main/docs/engineering/github-pages-demo.md) · [Opening screen](demo-previews/Autonomous-EHS-Management.jpg) · [Latest release](https://github.com/SafetyMP/Autonomous-EHS-Management/releases/latest)

## Tracking a specialist’s reply

**Clinic administration** · [Asclepius](https://github.com/SafetyMP/Asclepius)

Willow Clinic wants to cut the time mentors spend training new coordinators. Removing a name from the call list too soon can leave a specialist’s report missing.

Follow Maya’s appointment and letters. Next, try Nora’s unfamiliar case. Would a one-page guide teach the distinction as well?

[Read the story · Three messages and one call the next shift can skip](lessons/asclepius.md) · [Technical breakdown](lessons/asclepius.md#technical-breakdown)

**What to measure in a pilot**

Check premature closures and repeat calls separately on new cases. Include mentor time. Clinical review remains outside the exercise.

[Published demo](https://safetymp.github.io/Asclepius/) · [Technical guide](https://github.com/SafetyMP/Asclepius/blob/main/docs/adr/0014-referral-filing-rule.md) · [Opening screen](demo-previews/Asclepius.jpg) · [Latest release](https://github.com/SafetyMP/Asclepius/releases/latest)

## Choosing what a study team may receive

**Data stewardship** · [Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange)

Anna’s study coordinator needs to check her age by noon or Anna waits a month. Two other teams have different jobs and different limits on what they can receive.

Try a checklist, then change how long the exchange takes. Try the receiving team’s job. Which delays can you prevent, and which requests must wait?

[Read the story · Would two more identifiers help anyone finish the work?](lessons/exchange.md) · [Technical breakdown](lessons/exchange.md#technical-breakdown)

**What to measure in a pilot**

Count tasks completed within permission, avoidable delays and disclosures outside the agreement. A justified refusal can be the right outcome.

[Published demo](https://safetymp.github.io/Healthcare-Data-Exchange/) · [Technical guide](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/operations/exchange-operations.md) · [Opening screen](demo-previews/Healthcare-Data-Exchange.jpg) · [Latest release](https://github.com/SafetyMP/Healthcare-Data-Exchange/releases/latest)

## Verifying a withdrawal at the gateway

**Privacy operations** · [healthcare-policy](https://github.com/SafetyMP/healthcare-policy)

The network can publish a research rule once. The director still has to ask which offices put it into use. Anna’s separate decision to withdraw permission raises a second question. What did staff actually receive?

Compare updating each system with sharing a single rule. Follow up on the office still using an earlier version. Then reconstruct the eight minutes after Anna’s withdrawal.

[Read the story · Eight minutes after withdrawal](lessons/policy.md) · [Technical breakdown](lessons/policy.md#technical-breakdown)

**What to measure in a pilot**

Compare total staff time for the same change across the same offices. Count missing confirmations and unresolved earlier copies separately. Healthcare Data Exchange hosts this exercise.

[Published demo](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) · [Technical guide](https://github.com/SafetyMP/healthcare-policy/blob/main/docs/operations/exchange-operations.md) · [Opening screen](demo-previews/healthcare-policy.jpg) · [Latest release](https://github.com/SafetyMP/healthcare-policy/releases/latest)

## Coordinating a customer credit across teams

**Operations leadership** · [CorpOS](https://github.com/SafetyMP/CorpOS)

Ada’s $49 credit is missing. A restart could interrupt checkout for every customer. The decision depends on whether other payments are failing too.

Compare the two reports. If you propose a restart, check who is still on duty when the second vote arrives. Then decide what Support can honestly tell Ada.

[Read the story · The $49 decision that could interrupt every payment](lessons/corp.md) · [Technical breakdown](lessons/corp.md#technical-breakdown)

**What to measure in a pilot**

Count premature restarts, valid work held up and credits actually confirmed. Compare with a ticket that names the current voters and the owner of Ada’s call.

[Published demo](https://safetymp.github.io/CorpOS/) · [Technical guide](https://github.com/SafetyMP/CorpOS/blob/main/docs/guides/approval-replay.md) · [Opening screen](demo-previews/CorpOS.jpg) · [Latest release](https://github.com/SafetyMP/CorpOS/releases/latest)

## Answering a customer about release approval

**Customer assurance** · [SOC-2](https://github.com/SafetyMP/SOC-2)

Priya told Eastbank that two people approved the route file. The delivery record changed overnight. Which customers need a correction before Friday?

Compare reusing previous replies with reviewing all of them. Change the evidence behind one answer. Then take the customer’s seat and decide whether its own depots are ready.

[Read the story · What happens to yesterday’s assurance?](lessons/soc.md) · [Technical breakdown](lessons/soc.md#technical-breakdown)

**What to measure in a pilot**

Count missed corrections, unnecessary reviews and staff time. A supported reply tells the customer what was approved. The customer still needs evidence of what its drivers received.

[Published demo](https://safetymp.github.io/SOC-2/) · [Technical guide](https://github.com/SafetyMP/SOC-2/blob/main/docs/guides/release-evidence.md) · [Opening screen](demo-previews/SOC-2.jpg) · [Latest release](https://github.com/SafetyMP/SOC-2/releases/latest)

## Investigating a disputed tool decision

**Service delivery** · [FidusGate](https://github.com/SafetyMP/FidusGate)

A team wants to fix double bookings. Its proposed update would also change the rules governing the AI assistant that helped write it. Maya has to decide who gets to change those rules.

Challenge the team’s account. Separate the scheduling proposal and check whether the right person approved it. Follow any conflict between permission and action to an investigator.

[Read the story · Two crews, one job and a disputed release](lessons/fidus.md) · [Technical breakdown](lessons/fidus.md#technical-breakdown)

**What to measure in a pilot**

Compare missed contradictions, useful changes delayed and time to identify the right owner. Count dispatch calls and late visits separately when evaluating the scheduling fix.

[Published demo](https://safetymp.github.io/FidusGate/#/case) · [Technical guide](https://github.com/SafetyMP/FidusGate/blob/main/docs/guides/protected-change-review.md) · [Opening screen](demo-previews/FidusGate.jpg) · [Latest release](https://github.com/SafetyMP/FidusGate/releases/latest)

## Reviewing a changed release artifact

**Release engineering** · [Corporate/Site Harness](https://github.com/SafetyMP/corporate-site-harness/blob/main/docs/HOW_IT_WORKS.md) · archived written case

Your team has ten minutes left in a customer’s deployment window. The name on the release package matches the test report. Which package can go forward for human approval? Each fingerprint is a short code derived from the file contents. The same name can hide different contents. These are shortened examples.

| Time | Record | File | Content fingerprint |
| --- | --- | --- | --- |
| 14:00 | Passed verification | release.zip | `3bfc269594ef` |
| 14:05 | Package A | release.zip | `fb04dcb6970e` |
| 14:07 | Package B | release.zip | `3bfc269594ef` |

<details>
<summary>Send package A because it has the right name</summary>

The contents changed. The check covers another file. Request fresh verification for A before seeking approval. Otherwise the customer could receive an untested change.

</details>

<details>
<summary>Send package B with the earlier evidence</summary>

The displayed fingerprint matches. Confirm the full fingerprint and other required evidence, including the current handoff, before asking the human approver. The match alone cannot authorize a deployment.

</details>

<details>
<summary>Retest both packages</summary>

This catches A, but it may consume the release window. If B’s complete evidence still applies, only A needs a fresh test for the file change. Check whether B is the version the customer expects.

</details>

[Read the story · Which package should reach the approver?](lessons/archive.md) · [Technical breakdown](lessons/archive.md#technical-breakdown)

**What to measure in a pilot**

Count changed files caught and minutes spent retesting identical packages. The archived harness is preserved for study.