# Find a case by the work you do

Start with a decision you recognize. Each case uses fictional records you can inspect before you act. After you try it, the sponsor question gives you a way to judge whether the proposed change would earn its keep.

**Operations and finance**

- [Buying parts for production](#buying-parts-for-production) · Agentic Process Safety
- [Answering a customer about a shipment](#answering-a-customer-about-a-shipment) · Commerce Reliability Kit
- [Handing a safety repair to the next shift](#handing-a-safety-repair-to-the-next-shift) · Autonomous EHS Management
- [Checking a change to the leave portal](#checking-a-change-to-the-leave-portal) · HR ERP
- [Timing payments ahead of a funding meeting](#timing-payments-ahead-of-a-funding-meeting) · Financial Digital Twin
- [Preparing a client invoice](#preparing-a-client-invoice) · Professional Service Automation

**Healthcare and exchange operations**

- [Tracking a specialist’s reply](#tracking-a-specialists-reply) · Asclepius
- [Choosing what a study team may receive](#choosing-what-a-study-team-may-receive) · Healthcare Data Exchange
- [Verifying a withdrawal at the gateway](#verifying-a-withdrawal-at-the-gateway) · healthcare-policy

**Platforms and assurance**

- [Coordinating a customer credit across teams](#coordinating-a-customer-credit-across-teams) · CorpOS
- [Answering a customer about release approval](#answering-a-customer-about-release-approval) · SOC-2
- [Investigating a disputed tool decision](#investigating-a-disputed-tool-decision) · FidusGate

[Reviewing a changed release artifact](#reviewing-a-changed-release-artifact) is a written case from the archived Corporate/Site Harness.

A **Published demo** opens the project’s hosted case. PSA offers a **Standalone demo** of its billing exercise. To follow a decision into the software, open its technical guide or use the implementation link beside it to explore the source and tests.

## Buying parts for production

**Agentic Process Safety.** A buyer needs 24 bearings for Thursday’s assembly. Finance approved the spend, but stock, quote validity and the age of that approval can change while the order waits. A late order can stop the line. An order sent after the quote expires can leave the buyer reconciling unexpected terms with Finance.

**Your decision.** What should the purchasing agent be allowed to do when it reaches the supplier with that approval?

[Published demo](https://safetymp.github.io/Agentic-Process-Safety/#/study) · [Technical guide](https://safetymp.github.io/Agentic-Process-Safety/#/overview?age=60&quote=13%3A55&stock=unknown&trial=15) · [Purchase checks and recorded trials](https://github.com/SafetyMP/Agentic-Process-Safety#how-aps-investigates-a-workflow) · [Screenshot — The bearing order from purchase approval to the assembly line](demo-previews/Agentic-Process-Safety.jpg)

**Who would fund it?** The supply-chain lead can compare a rule in the purchasing system with a four-week agent pilot running alongside it. Which catches stale orders, and how much buyer time does each take?

## Answering a customer about a shipment

**Commerce Reliability Kit.** Mina needs five lamps for her café’s opening night. North Quay sent one shipping notice. Jo at the service desk can see the order, but the packing crew recorded what went into the carton. Calling the bench takes a packer away from the next order.

**Your decision.** What can Jo tell Mina in time for her to arrange a pickup?

[Published demo](https://safetymp.github.io/commerce-reliability-kit/) · [Technical guide](https://safetymp.github.io/commerce-reliability-kit/#technical) · [Order capture and line reconciliation](https://github.com/SafetyMP/commerce-reliability-kit#follow-jos-order-into-the-code) · [Screenshot — How checkout, packing and support see the same order](demo-previews/commerce-reliability-kit.jpg)

**Who would fund it?** The merchant operations lead can compare manual checks with a test of the checkout-to-packing connection. Count calls avoided and promises the packing evidence could actually support.

## Handing a safety repair to the next shift

**Autonomous EHS Management.** After a conveyor near miss, maintenance installs a guard. Maya owns the corrective action. Alex, the safety reviewer, needs observations from people who worked the line. A closed work order tells the next shift little about how the guard performs under load.

**Your decision.** The original notes cover an idle conveyor. Alex now needs evidence from a loaded run. Compare the two conditions, add fresh observations from both shifts and decide what to do about an earlier concern. A separate [dock exercise](https://safetymp.github.io/Autonomous-EHS-Management/#/case?section=brief) covers gathering observations.

[Published demo](https://safetymp.github.io/Autonomous-EHS-Management/) · [Technical guide](https://safetymp.github.io/Autonomous-EHS-Management/#/technical) · [Shift evidence and review permissions](https://github.com/SafetyMP/Autonomous-EHS-Management/blob/main/docs/shift-evidence.md) · [Screenshot — A conveyor repair crosses a shift change](demo-previews/Autonomous-EHS-Management.jpg)

**Who would fund it?** The plant manager can compare email, a tracker and a shared action record. Can another shift verify the evidence without sending Maya back to the floor?

## Checking a change to the leave portal

**HR ERP.** Alex wants to plan a day off. A coding agent changed how the employee portal selects a paid time off statement. The portal has access to both the current statement and one that takes effect next week. A premature increase could leave Alex and the shift manager planning around hours Alex cannot use.

**Your decision.** As the People Operations reviewer, compare the two builds at noon on December 10. Would you recommend releasing the change? Give quality assurance the statement dates needed to reproduce your decision.

[Published demo](https://safetymp.github.io/HR-ERP/) · [Technical guide](https://safetymp.github.io/HR-ERP/#/technical?panel=request) · [Leave rules and release evidence](https://github.com/SafetyMP/HR-ERP#trace-the-release-evidence) · [Screenshot — The same day off as seen by the employee, manager and HR](demo-previews/HR-ERP.jpg)

**Who would fund it?** The HR technology owner can compare a reviewer checklist, a balance regression test and a broader test pilot. Track missed balance defects alongside review time.

## Timing payments ahead of a funding meeting

**Financial Digital Twin.** Northstar Bank projected an €8 million funding gap at 10:00. At 10:10 Treasury sends another file. The chief financial officer needs a briefing. Borrowing too much costs money. Overlooking a shortfall could leave payments uncovered.

**Your decision.** As the independent risk reviewer, check whether the new file covers the same bank and period. Which figures belong in the briefing, and what should happen to the original record? In the separate [dollar payments exercise](https://safetymp.github.io/Financial-Digital-Twin-Compliance/#payments-desk), time a customer batch when a transfer arrives late.

[Published demo](https://safetymp.github.io/Financial-Digital-Twin-Compliance/) · [Technical guide](https://safetymp.github.io/Financial-Digital-Twin-Compliance/workspace/) · [Payment timing and the alert pipeline](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance#follow-northstars-decisions-into-the-code) · [Screenshot — Northstar’s treasury and risk teams prepare for their funding meeting](demo-previews/Financial-Digital-Twin-Compliance.jpg)

**Who would fund it?** The CFO can test whether a shared review file saves time and lets a second reviewer trace the figures to the same source and date.

## Preparing a client invoice

**Professional Service Automation.** A warehouse client corrects its acceptance of a $60,000 consulting project from 50% to 35%. Finance has already issued $18,000. Two project managers have drawn up separate drafts against the earlier sign-off. Sending too much could trigger a billing dispute. Holding every order could delay unrelated invoices.

**Your decision.** Review order WD-14 as the project accountant. If you remove the $6,000 draft, does the other draft fit? Compare the original register with your preview. The [single-draft case](https://safetymp.github.io/Professional-Service-Automation/friday.html) covers the client’s purchase order.

[Standalone demo](https://safetymp.github.io/Professional-Service-Automation/) · [Technical guide](https://safetymp.github.io/Professional-Service-Automation/?treatment=hold#technical/selected) · [Review a register locally](https://github.com/SafetyMP/Professional-Service-Automation/blob/main/docs/exception-queue.md) · [Screenshot — Delivery, finance and client payables prepare for Friday billing](demo-previews/Professional-Service-Automation.jpg)

**Who would fund it?** The finance partner can compare the workbook, a draft register and a parallel billing pilot. Count review time and corrections on the same projects.

The standalone case uses synthetic records and runs in the browser. To exercise a signed-in billing transaction against PostgreSQL, follow the [local setup](https://github.com/SafetyMP/Professional-Service-Automation#quick-start).

## Tracking a specialist’s reply

**Asclepius.** Maya is waiting for Willow to call after her visit. Willow asked Cedar’s specialist to send a written report. Cedar also has an earlier referral for Maya. Willow’s coordinator keeps a list for the next shift. Filing the wrong letter could stop follow-up too soon. Overlooking the right one sends both clinics chasing paperwork.

**Your decision.** Does this letter answer Willow’s open request? Compare it with the other letter before marking a report received. A clinician still owns review of the report and Maya’s care.

[Published demo](https://safetymp.github.io/Asclepius/) · [Technical guide](https://safetymp.github.io/Asclepius/workspace/) · [Referral matching and record validation](https://github.com/SafetyMP/Asclepius#follow-a-referral-through-the-code) · [Screenshot — Willow sends Maya’s request to Cedar and waits for a specialist’s letter](demo-previews/Asclepius.jpg)

**Who would fund it?** The education lead can compare a mentor walkthrough, a one-page guide and a practice exercise. Can learners explain a new referral a week later, and how much instructor time did it take?

## Choosing what a study team may receive

**Healthcare Data Exchange.** One row on a study roster has Anna’s record ID. The study coordinator wants a birth date to check an age requirement. The exchange data steward can inspect the requester, purpose, consent and fields. An unnecessary hold sends two teams back to the roster. An overly broad packet exposes more of Anna’s record.

**Your decision.** Which fields, if any, would you prepare for this requester? See what the coordinator could do with each packet. The study team decides eligibility.

[Published demo](https://safetymp.github.io/Healthcare-Data-Exchange/) · [Technical guide](https://safetymp.github.io/Healthcare-Data-Exchange/#technical/research/withheld/fields/selected) · [Consent checks and field filtering](https://github.com/SafetyMP/Healthcare-Data-Exchange#trace-the-disclosure-decision-in-code) · [Screenshot — The steward’s desk and the open row on Anna’s study roster](demo-previews/Healthcare-Data-Exchange.jpg)

**Who would fund it?** The exchange operations director can compare manual reviews with a checklist or a rules-assisted pilot. Sample both excess disclosures and authorized requests held up.

## Verifying a withdrawal at the gateway

**healthcare-policy.** Anna has withdrawn permission for research. The steward recorded her choice. The same team may try again, and the privacy officer wants to know what the gateway will do. Its access rule and its copy of Anna’s consent can arrive separately. A premature assurance puts Anna’s privacy at risk. An unnecessary blanket hold delays other work.

**Your decision.** Can you confirm the next matching read will be denied here, or does someone still need to verify it? Inspect the receiving gateway’s record, then try the other shift file.

[Published demo](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) · [Technical guide](https://safetymp.github.io/Healthcare-Data-Exchange/#operator-guide) · [Policy publication and consent updates](https://github.com/SafetyMP/healthcare-policy#how-the-mirror-fits) · [Screenshot — The access rule and Anna’s withdrawal take separate paths to the gateway](demo-previews/healthcare-policy.jpg)

**Who would fund it?** The exchange operations director can weigh independent rule releases against the cost of maintaining distribution and verifying receipt. The exchange owns the rule and the companion repository mirrors it.

## Coordinating a customer credit across teams

**CorpOS.** Ada reports a missing $49 credit. Support sees her statement, Finance sees the ledger and the on-call engineer can check the billing service shared by every account. A second refund could pay Ada twice. An unnecessary restart could disrupt other customers.

**Your decision.** As platform lead, test whether two votes authorize a restart. Try two accounts held by the same person, then change who owns Support between votes. Download the disagreement for replay. [Follow Ada’s credit](https://safetymp.github.io/CorpOS/#case) to see what remains to be checked after a restart.

[Published demo](https://safetymp.github.io/CorpOS/) · [Technical guide](https://safetymp.github.io/CorpOS/#guide) · [Replay a downloaded approval history](https://github.com/SafetyMP/CorpOS/blob/main/docs/guides/approval-replay.md) · [Screenshot — Support, finance and operations each see one part of Ada’s credit](demo-previews/CorpOS.jpg)

**Who would fund it?** The platform engineering lead can compare the ticket queue, a handoff checklist and a shadow pilot. Time how long it takes the next person to find the owner and authority for each action.

## Answering a customer about release approval

**SOC-2.** Eastbank uses Cedarline’s software to route deliveries from one depot. Before adding two more depots on Friday, Alex asks who checked the June update. Priya, Cedarline’s compliance lead, has repository settings and can request release records. A weak answer leaves the customer guessing about the next update.

**Your decision.** Can Priya connect two approvals to the exact file Eastbank received? Try matching the reviews, then change one byte in the deployed file. Compare the customer reply with the private request for evidence. The [June timeline](https://safetymp.github.io/SOC-2/#case) covers the earlier review question.

[Published demo](https://safetymp.github.io/SOC-2/) · [Technical guide](https://safetymp.github.io/SOC-2/#technical) · [Review a sanitized release packet](https://github.com/SafetyMP/SOC-2/blob/main/docs/release-evidence.md) · [Screenshot — Eastbank considers expanding dispatch software from one depot to three](demo-previews/SOC-2.jpg)

**Who would fund it?** The compliance lead can compare the generated drafts with a structured reply template. Count unsupported claims, missing evidence requests, internal details disclosed and time to a usable answer.

## Investigating a disputed tool decision

**FidusGate.** Harbor Dispatch has a fix for duplicate appointments. While preparing it, a coding assistant requested an edit to its permissions file. Maya, the release lead, has a forwarded decision. Platform security has the archive. Dispatchers are calling crews by hand while the release waits.

**Your decision.** What can Maya put in the change ticket from the forwarded copy, the signed receipt and the file history?

[Published demo](https://safetymp.github.io/FidusGate/#/case) · [Technical guide](https://safetymp.github.io/FidusGate/#/technical?packet=received&fixture=FG-1048&stage=signature) · [Signed decisions and independent file history](https://github.com/SafetyMP/FidusGate#follow-mayas-evidence-through-the-code) · [Screenshot — Maya’s ticket and the customer fix waiting on the investigation](demo-previews/FidusGate.jpg)

**Who would fund it?** The platform security lead can compare a standard log export with a signed-receipt pilot. Count investigation time and the work of managing trusted signing keys.

## Reviewing a changed release artifact

**Corporate/Site Harness · archived written case.** You own Friday’s site release. A developer corrects a routing value after verification and sends a new file with the same name. Delaying the release costs a deployment window. Reusing the earlier result could put an unchecked revision on the site.

| Record | Filename | File contents |
| --- | --- | --- |
| Verified at 14:00 | routes.txt | `route=2` |
| Submitted at 14:10 | routes.txt | `route=3` |

**Your decision.** Can you rely on the 14:00 result for the file in front of you? What would you request before asking a human to approve the release?

<details>
<summary>Compare your answer with the archived workflow</summary>

The prior check covers a different file. Request a new verification record tied to the current file’s digest, then send the matching evidence for human approval. A matching filename alone cannot establish that the contents stayed the same.

[Try the one-byte change in the SOC-2 demo](https://safetymp.github.io/SOC-2/?release-review=matched&release-deployment=changed#release). This related exercise checks a customer claim. It does not run the archived harness.

</details>

**Who would fund it?** A release engineering lead can time the checks and see whether reviewers spot the substitution. At six minutes saved on each of 30 packets a month, the team recovers three hours. Two hours of monthly upkeep leave one hour toward a twelve-hour setup. At 20 packets, the time savings only cover upkeep. Those are illustrative assumptions a team can replace with its own. [Read the archived workflow](https://github.com/SafetyMP/corporate-site-harness/blob/main/docs/HOW_IT_WORKS.md)

[Portfolio home](../README.md) · [Publication and source notes](portfolio-sources.md)
