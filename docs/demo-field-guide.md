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

Customers are waiting for dispatch notices. A checkout record can disagree with the packing record. Release the entire batch, then check the orders individually. Find the customers who can get an accurate answer now.

Mina needs five lamps for opening night. A faster notice helps only while she can still change her plans. Try giving her an answer before deciding which other customers should have to wait.

[Read the story · The price of an early promise](lessons/commerce.md) · [Technical breakdown](lessons/commerce.md#technical-breakdown)

**What to measure in a pilot**

Review how often a notice needed a correction and how long verified customers waited. Count unresolved orders separately.

[Published demo](https://safetymp.github.io/commerce-reliability-kit/) · [Technical guide](https://github.com/SafetyMP/commerce-reliability-kit/blob/main/docs/guides/demo-guide.md) · [Opening screen](demo-previews/commerce-reliability-kit.jpg) · [Latest release](https://github.com/SafetyMP/commerce-reliability-kit/releases/latest)

## Buying parts for production

**Procurement** · [Agentic Process Safety](https://github.com/SafetyMP/Agentic-Process-Safety)

Production needs parts. The supplier can change the terms between approval and dispatch. Compare rechecking the order with stopping every purchase. Which policy protects the buyer without holding up valid work?

Purchasing has two ways to protect Thursday’s run. A buyer can check every order again, or the existing system can return just the exceptions. Try both before deciding what discretion an AI assistant should have.

[Read the story · The second between permission and purchase](lessons/aps.md) · [Technical breakdown](lessons/aps.md#technical-breakdown)

**What to measure in a pilot**

Count unacceptable orders sent and valid orders held per 100 decisions. Track resubmissions separately so duplicate orders stay visible.

[Published demo](https://safetymp.github.io/Agentic-Process-Safety/#/study) · [Technical guide](https://github.com/SafetyMP/Agentic-Process-Safety/blob/main/docs/DISPATCH_BOUNDARY_EVALUATION.md) · [Opening screen](demo-previews/Agentic-Process-Safety.jpg) · [Latest release](https://github.com/SafetyMP/Agentic-Process-Safety/releases/latest)

## Preparing a client invoice

**Client services** · [Professional Service Automation](https://github.com/SafetyMP/Professional-Service-Automation)

Two teams want to bill $10,000 on Friday. The client now accepts only $3,000 beyond what has already been billed. Compare holding both requests with splitting the remaining allowance. Which owner needs to revise a draft?

Separate reviews can make both drafts look reasonable. A shared review lets the leads find the conflict while they can still change the bill. The controller needs to know how much accepted work would be delayed by holding everything.

[Read the story · Two project leads, one client promise](lessons/psa.md) · [Technical breakdown](lessons/psa.md#technical-breakdown)

**What to measure in a pilot**

Track valid billing delayed at month end alongside credits issued for overbilling. Check collection separately.

[Published demo](https://safetymp.github.io/Professional-Service-Automation/) · [Technical guide](https://github.com/SafetyMP/Professional-Service-Automation/blob/main/docs/guides/rebilling.md) · [Opening screen](demo-previews/Professional-Service-Automation.jpg) · [Latest release](https://github.com/SafetyMP/Professional-Service-Automation/releases/latest)

## Timing payments ahead of a funding meeting

**Treasury** · [Financial Digital Twin](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance)

The bank has €92 million available to cover €100 million due. One forecast closes the gap. A second forecast challenges it. Decide what to tell the CFO and compare your brief with one based on the last file received.

A forecast that refreshes faster can leave the next reviewer less certain. The test is whether Treasury can revise a figure without losing the basis for an earlier decision.

[Read the story · What the CFO knew at 10:00](lessons/finance.md) · [Technical breakdown](lessons/finance.md#technical-breakdown)

**What to measure in a pilot**

Count corrections made after the meeting and time to reconcile each revision. Count exposure separately from savings.

[Published demo](https://safetymp.github.io/Financial-Digital-Twin-Compliance/) · [Technical guide](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/blob/main/docs/LIQUIDITY-CORRECTION-REVIEW.md) · [Opening screen](demo-previews/Financial-Digital-Twin-Compliance.jpg) · [Latest release](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance/releases/latest)

## Checking a change to the leave portal

**People operations** · [HR ERP](https://github.com/SafetyMP/HR-ERP)

A ten-day request takes 80 hours. One view shows 88 hours, another 72. Work out what an employee could reasonably plan, then change the number of days to find when the discrepancy matters.

Alex’s trip can fit even when the portal selected the wrong statement. A release approver must decide which tests to repeat when an assistant changes more than one part of the process.

[Read the story · Before Alex books the flight](lessons/hr.md) · [Technical breakdown](lessons/hr.md#technical-breakdown)

**What to measure in a pilot**

Track disputed statements that change a request outcome and the time needed to trace each one. Leave approval stays with the employer.

[Published demo](https://safetymp.github.io/HR-ERP/) · [Technical guide](https://github.com/SafetyMP/HR-ERP/blob/main/demo/README.md) · [Opening screen](demo-previews/HR-ERP.jpg) · [Latest release](https://github.com/SafetyMP/HR-ERP/releases/latest)

## Handing a safety repair to the next shift

**Site operations** · [Autonomous EHS](https://github.com/SafetyMP/Autonomous-EHS-Management)

Two shifts report on the same corrective action. A new concern arrives after the initial reports. Decide who needs a follow-up at each handoff. Compare your requests with a tracker that carries earlier answers forward.

The fastest way to fill a shift log is to count signatures. The coordinator has a different job. Find out which observation is still missing and keep a named owner on the concern until someone resolves it.

[Read the story · The repair is finished. What should the next shift check?](lessons/ehs.md) · [Technical breakdown](lessons/ehs.md#technical-breakdown)

**What to measure in a pilot**

Count duplicate requests and late concerns missed per handoff. The example concerns record review only. Site staff retain responsibility for real work.

[Published demo](https://safetymp.github.io/Autonomous-EHS-Management/) · [Technical guide](https://github.com/SafetyMP/Autonomous-EHS-Management/blob/main/docs/github-pages-demo.md) · [Opening screen](demo-previews/Autonomous-EHS-Management.jpg) · [Latest release](https://github.com/SafetyMP/Autonomous-EHS-Management/releases/latest)

## Tracking a specialist’s reply

**Clinic administration** · [Asclepius](https://github.com/SafetyMP/Asclepius)

Willow Clinic needs a written reply from a specialist. A scheduled visit is the first of three updates about Maya. Choose when to stop following up for a particular report. Use the coaching feedback to distinguish closing too soon from contacting a clinic again unnecessarily.

Clearing names from the call list can look like progress. A supervisor needs to know whether staff can recognize the right letter on a case they have never seen.

[Read the story · Three messages and one call the next shift can skip](lessons/asclepius.md) · [Technical breakdown](lessons/asclepius.md#technical-breakdown)

**What to measure in a pilot**

Use new fictional cases for the second round. Score premature closures and redundant follow-ups separately. Clinical review remains outside the exercise.

[Published demo](https://safetymp.github.io/Asclepius/) · [Technical guide](https://github.com/SafetyMP/Asclepius/blob/main/docs/adr/0014-referral-filing-rule.md) · [Opening screen](demo-previews/Asclepius.jpg) · [Latest release](https://github.com/SafetyMP/Asclepius/releases/latest)

## Choosing what a study team may receive

**Data stewardship** · [Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange)

Several teams ask for information under the same consent. Decide what each team needs for its purpose. Look for a narrower response that lets a team compare record numbers but leaves the name check unfinished.

Start with the job each team has to finish. A large packet may expose unnecessary details. A smaller one may leave the recipient unable to do the work.

[Read the story · Would two more identifiers help anyone finish the work?](lessons/exchange.md) · [Technical breakdown](lessons/exchange.md#technical-breakdown)

**What to measure in a pilot**

Count requests completed with fewer fields, unnecessary disclosures and avoidable refusals. Synthetic examples cannot establish legal compliance.

[Published demo](https://safetymp.github.io/Healthcare-Data-Exchange/) · [Technical guide](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/exchange-operations.md) · [Opening screen](demo-previews/Healthcare-Data-Exchange.jpg) · [Latest release](https://github.com/SafetyMP/Healthcare-Data-Exchange/releases/latest)

## Verifying a withdrawal at the gateway

**Privacy operations** · [healthcare-policy](https://github.com/SafetyMP/healthcare-policy)

At 09:00 Anna withdrew permission for researchers to see her record. At 09:08 the system refused a request. Can the privacy officer close the inquiry? Check what happened in the intervening eight minutes.

Anna wants to know what happened after she changed her mind. A central update is only the start of the answer. The privacy lead needs evidence from each place that could still act on her information.

[Read the story · Eight minutes after withdrawal](lessons/policy.md) · [Technical breakdown](lessons/policy.md#technical-breakdown)

**What to measure in a pilot**

Measure how long it takes to confirm what each system did after permission ended. Healthcare Data Exchange hosts this exercise for the team that publishes the rules.

[Published demo](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) · [Technical guide](https://github.com/SafetyMP/healthcare-policy/blob/main/docs/operations/exchange-operations.md) · [Opening screen](demo-previews/healthcare-policy.jpg) · [Latest release](https://github.com/SafetyMP/healthcare-policy/releases/latest)

## Coordinating a customer credit across teams

**Operations leadership** · [CorpOS](https://github.com/SafetyMP/CorpOS)

A missing $49 credit leads to a proposed restart that could interrupt every customer’s payments. One voter goes off duty before the second vote. Compare keeping the votes with checking who is still in charge. Find a case where stopping all work also carries a cost.

Start with the complaint that brought everyone together. If billing is healthy, a restart could disrupt every customer and still leave Ada waiting. If failures are spreading, tracing only her credit misses the wider problem.

[Read the story · The $49 decision that could interrupt every payment](lessons/corp.md) · [Technical breakdown](lessons/corp.md#technical-breakdown)

**What to measure in a pilot**

Separate invalid authorizations from actual restarts and record delay on valid requests. Simulated histories show possibilities, not incident rates.

[Published demo](https://safetymp.github.io/CorpOS/) · [Technical guide](https://github.com/SafetyMP/CorpOS/blob/main/docs/guides/approval-replay.md) · [Opening screen](demo-previews/CorpOS.jpg) · [Latest release](https://github.com/SafetyMP/CorpOS/releases/latest)

## Answering a customer about release approval

**Customer assurance** · [SOC-2](https://github.com/SafetyMP/SOC-2)

Eastbank may add two more depots on Friday. Yesterday’s route confirmation now conflicts with an updated delivery record. Decide whether yesterday’s statement still holds, then see how the response changes if the customer already received it.

A saved answer is useful until the evidence changes. Priya must decide what to correct. Eastbank must decide whether its own drivers and depots are ready for the change.

[Read the story · What happens to yesterday’s assurance?](lessons/soc.md) · [Technical breakdown](lessons/soc.md#technical-breakdown)

**What to measure in a pilot**

Review the time to correct unsupported claims and the number of valid responses delayed. The exercise supplies no audit opinion.

[Published demo](https://safetymp.github.io/SOC-2/) · [Technical guide](https://github.com/SafetyMP/SOC-2/blob/main/docs/release-evidence.md) · [Opening screen](demo-previews/SOC-2.jpg) · [Latest release](https://github.com/SafetyMP/SOC-2/releases/latest)

## Investigating a disputed tool decision

**Service delivery** · [FidusGate](https://github.com/SafetyMP/FidusGate)

A scheduling error sends two crews to one customer. The fix comes with a change to what a software assistant can do. Would you risk using both changes tonight or keep calling crews to check for duplicates? Compare the permission record with a separate account of what happened.

Dispatchers can call both crews today. A scheduling fix could save that work tomorrow. The release lead needs a way to separate the useful change from a change to who has authority.

[Read the story · Two crews, one job and a disputed release](lessons/fidus.md) · [Technical breakdown](lessons/fidus.md#technical-breakdown)

**What to measure in a pilot**

Count unsupported release decisions and dispatcher time spent checking appointments. Treat missing execution evidence as unknown. A signed decision alone cannot establish responsibility.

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