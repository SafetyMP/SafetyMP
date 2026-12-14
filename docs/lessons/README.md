# What changes when the work gets faster?

Suppose a plant cuts the time it takes to write a corrective action report from an hour to a minute. The maintenance team has finished the repair. The next shift still has to observe the line under load. If the faster report lets the supervisor get that observation before the crew leaves, the plant has gained something. If it lets the supervisor close the case before anyone asks, the same time saving has made the decision worse.

That hypothetical is one way to read the history of SafetyMP. The [September profile](https://github.com/SafetyMP/SafetyMP/commit/7bcb4fe32ebb0a6daee8807971e39517e0053260) started in environmental health and safety. A person owns the follow-up. A reviewer checks what happened. The question was whether that approach would travel to other departments as software took on more work. An [early qualification](https://github.com/SafetyMP/SafetyMP/commit/a7212682d610e0a1bf065b4e86003332c8dcd15a) matters today. Showing that individual checks work leaves open how they perform together in a real organization.

In October the [profile asked](https://github.com/SafetyMP/SafetyMP/commit/fe4e3181cb63c9a19556b04fdbd6699daeacf5fa) a broader question.

> How do organizations turn new technology into operating capability without losing control of execution?

The [November discussion of AI risk](https://github.com/SafetyMP/SafetyMP/commit/3727fc37d094ba6f1aefc1a239e63c442a4cec8e) gave the second half of that question equal weight. Escalating everything protects a purchasing department from placing an order on the wrong terms. It can also leave a production line waiting for parts. The [business transformation perspective](https://github.com/SafetyMP/SafetyMP/commit/27ac23287e53d336322435da697985310b961e27) takes the next step. Before buying a faster way to complete a task, ask why the organization does it that way.

## Would you fund the next month?

**A fictional investment meeting.** Your plant has one month of analyst time left. Purchasing wants an AI assistant. Finance wants a better way to track changes to cash forecasts. The site manager wants help with shift handoffs. All three sponsors say their teams will save time. You can fund one trial. Which claim would you challenge first?

| Sponsor | What looks promising | Question for the next person |
| --- | --- | --- |
| Purchasing | Buyers expect to spend less time checking routine orders. | Can the buyer still stop a commitment after the supplier changes the price? |
| Finance | Treasury can produce a new forecast before the next call. | Can a second reviewer reconstruct which forecast justified borrowing? |
| Plant operations | The coordinator can collect reports from both shifts sooner. | Who reopens the review when an operator questions the log? |

<details>
<summary>Start with purchasing · What would the assistant add?</summary>

The current purchasing system can check an approval again just before placing an order. That is a less expensive proposal to price first. In the [buyer’s case](aps.md), a supplier changes the quote while the approval is still current. A fast approval check alone can miss the changed terms.

Ask the buyer to try the revised rule and the assistant on the same orders, including unanswered supplier requests. Count orders placed on changed terms, valid ones that missed their deadline and time spent investigating. Start with the assistant observing decisions. Give it more authority only if it improves on the rule and the buyer can intervene in time.

</details>

<details>
<summary>Start with Finance · Which decision can the next reviewer defend?</summary>

Two updates compete to replace the morning forecast. A borrowing decision based on the latest one might be right by chance. In the [funding case](finance.md), changing which forecast the update replaces changes whether the same €18 million figure is usable.

Give a colleague the meeting record and both corrections. Try a checklist first. If the colleague can still cite the wrong source, compare the linked history on unseen examples. Ask the CFO to weigh unsupported borrowing and delayed decisions alongside review time.

</details>

<details>
<summary>Start with plant operations · Which handoff pays for itself?</summary>

The coordinator already has two names. One crew observed the line while it was idle. Repeating both checks consumes time. Forwarding both misses a needed observation. Try [the shift](ehs.md) and then change the expected workload.

At the illustrative rates, the shared tracker costs $1,400 less at 600 reviews a year. At 1,200, the proposed console costs $1,600 less. The threshold is 880 reviews. Ask the site manager to measure actual volume, missing accounts and time through the final decision. A quicker review that loses a dispute fails the trial.

</details>

**Now change the constraint.** Suppose the buyer can implement the rule next week, Finance can already defend its decisions with a checklist and the plant handles 1,200 reviews. Which trial still has a reason to exist? What if the plant handles only 600? A defensible recommendation can be to keep all three current systems and spend the month improving a handoff.

These are separate simulations. Their numbers cannot be added to estimate a company return.

<details>
<summary>Fund the plant trial at 1,200 reviews</summary>

The $1,600 difference buys a reason to test the proposal. It leaves little room for extra work. For example, an extra two minutes of supervisor time on each review adds 40 hours a year. If that time costs $40 an hour and is outside the original estimate, the entire advantage disappears.

For the first month, keep the existing process in charge. Give a second coordinator the same cases, including late disputes, and time both people through a defensible decision. Stop if the new process loses a concern. Reprice the work before expanding.

</details>

<details>
<summary>Keep the tracker at 600 reviews</summary>

Give the analyst a different assignment. Find the last ten cases that came back after sign-off. Ask the next shift which missing fact made them reopen each one. Change the tracker to record who will obtain that fact and when they will return. Compare the next ten cases for overlooked disputes and repeat calls. If a named owner solves the problem, the improvement can survive without a new purchase.

</details>

## Who gets the time back?

Consider a purchasing department that frees up an hour. The buyer can review the handful of orders whose terms have changed while ordinary orders go through. In a clinic, the same question leads somewhere else. A coordinator can find out why a specialist’s report is missing while leaving completed requests alone. In each case the sponsor has to decide where the time will go, who can act and what result would justify the investment.

Research on [technology and productivity](https://www.nber.org/system/files/working_papers/w25148/w25148.pdf) describes how changes in processes and skills contribute to the value of a new technology. The [NIST AI playbook](https://airc.nist.gov/airmf-resources/playbook/govern/) asks organizations to distinguish what people and AI systems are responsible for. Both help frame a pilot. Neither establishes a return for these projects.

## What would change the recommendation?

In the [billing case](psa.md), blocking both invoices prevents an overcharge. It also leaves $3,000 of potential billing on the table. The question for Finance is whether the two project leads can agree on which work the client accepted before the billing deadline.

In the [referral exercise](asclepius.md), two groups can each get 12 out of 14 decisions right. One group stops follow-up too soon. The other chases reports already on file. An average score would send both groups to the same training. Their mistakes call for different coaching.

The same principle applies to software upgrades. Keep a case the current process gets right. Give the replacement that case alongside the one it was meant to fix. If the error simply moves to another customer, the pilot has exposed a tradeoff the sponsor needs to see.

## A decision for the leadership team

Choose one promise that customers or employees depend on. Give two teams the same unfamiliar cases. Let one use current practice and the other try a redesigned process. Switch methods for a second set. Have an independent reviewer check which promises held, which valid requests waited and who did the extra work. Include training, support and exception handling in the cost.

A pilot earns a wider trial when the people receiving the work can depend on it and the organization can afford to keep it that way. If the gains disappear once the next shift’s time is counted, change the process again.

## Explore the cases

These are interpretations of project history. The linked revisions document design choices. The scenarios are fictional, and the tests proposed below have no implied customer results.

### Where can a team stop repeating work?

- [The repair is finished. What should the next shift check?](ehs.md) · Autonomous EHS · [Technical breakdown](ehs.md#technical-breakdown)
- [Three messages and one call the next shift can skip](asclepius.md) · Asclepius · [Technical breakdown](asclepius.md#technical-breakdown)
- [The price of an early promise](commerce.md) · Commerce Reliability Kit · [Technical breakdown](commerce.md#technical-breakdown)

### How much authority should move with a job?

- [The second between permission and purchase](aps.md) · Agentic Process Safety · [Technical breakdown](aps.md#technical-breakdown)
- [The $49 decision that could interrupt every payment](corp.md) · CorpOS · [Technical breakdown](corp.md#technical-breakdown)
- [Two crews, one job and a disputed release](fidus.md) · FidusGate · [Technical breakdown](fidus.md#technical-breakdown)
- [Which package should reach the approver?](archive.md) · Corporate/Site Harness, archived · [Technical breakdown](archive.md#technical-breakdown)

### What can people count on today?

- [Before Alex books the flight](hr.md) · HR ERP · [Technical breakdown](hr.md#technical-breakdown)
- [Two project leads, one client promise](psa.md) · Professional Service Automation · [Technical breakdown](psa.md#technical-breakdown)
- [What the CFO knew at 10:00](finance.md) · Financial Digital Twin · [Technical breakdown](finance.md#technical-breakdown)

### What does the other party actually receive?

- [Would two more identifiers help anyone finish the work?](exchange.md) · Healthcare Data Exchange · [Technical breakdown](exchange.md#technical-breakdown)
- [Eight minutes after withdrawal](policy.md) · healthcare-policy · [Technical breakdown](policy.md#technical-breakdown)
- [What happens to yesterday’s assurance?](soc.md) · SOC-2 · [Technical breakdown](soc.md#technical-breakdown)

[Business case guide](../demo-field-guide.md) · [Portfolio](../../README.md)
