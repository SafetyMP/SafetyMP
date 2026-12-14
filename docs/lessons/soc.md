# What happens to yesterday’s assurance?

SOC-2 · Fictional case · [Try the decision](https://safetymp.github.io/SOC-2/) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

On Friday, Eastbank Food Co-op will decide whether to expand its routing software to two more depots. Alex wants to know whether two people approved the route file listed in the delivery record. Priya, the supplier’s compliance lead, has two accounts of the same delivery. Yesterday’s report names Route 2. Today’s report names Route 3. Each shows two approvals and a matching file. A driver following the wrong instructions could end up at the wrong store.

Priya has three customer answers to check. Reusing them all saves time but risks leaving a customer with a promise the company can no longer support. Starting every review from scratch costs 45 minutes in this example. Would comparing the old and new records first be worth the effort?

When two answers need full review, each takes 15 minutes. Finding and comparing evidence for all three adds nine minutes at three minutes apiece. That saves six minutes. At eight minutes apiece, the same method takes 54 minutes. A manager should find out how often an answer changes and how hard the evidence is to retrieve before buying a faster way to compare it.

## How a readiness score became a customer question

The [July design](https://github.com/SafetyMP/SOC-2/commit/dd512af21b79674eb12d98b61d9b68913828f125) proposed continuous measurement across two standards so teams could spot gaps before an audit. Almost immediately, [a correction to the scoring engine](https://github.com/SafetyMP/SOC-2/commit/555d886f6664ce8f57891e52971b7fbe1f8ae6c6) separated two checks that had been marked down together. A repository could protect its main branch while still falling short of the reviewer requirement. October’s [documentation correction](https://github.com/SafetyMP/SOC-2/commit/b85778349ba663e4f5b48a7f424d1ef480543939) made another distinction concrete. Checking when a document is due for review says nothing about who signed it.

The [November case](https://github.com/SafetyMP/SOC-2/commit/d02307d6313bfed548255c80f4329d99b9cf7d12) asked what a passing settings check could establish about one release. [GitHub’s review rules](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches) concern changes before merge. [Build attestations](https://docs.github.com/en/actions/concepts/security/artifact-attestations) address how software was produced. Eastbank still needs someone to identify what reached its drivers.

## Who must act now?

December’s [release comparison](https://github.com/SafetyMP/SOC-2/commit/2f9e74f39d414d5d4acaa24b2984130e678f159e) linked approvals to a build and a recorded deployment. [Rechecking the earlier answer](https://github.com/SafetyMP/SOC-2/commit/7f3fccca508bf623e13f2a61412a33f48ee58b18) exposed the contradiction that two individually consistent reports could hide. The [redesigned email thread](https://github.com/SafetyMP/SOC-2/commit/262c9f74c06caf0a26f6bf7b60c134e06bb62054) puts Priya in charge of the response. Engineering must reconcile the two files with Eastbank’s device records. If Priya sent the confirmation, she prepares a correction for Alex. If it remained a draft, she holds it and prepares an interim reply. If nobody knows, she checks the correspondence first.

If the two reports agree, Priya can confirm approval of the listed file. Only Eastbank can check what arrived on its devices. This [distinction affected the customer wording](https://github.com/SafetyMP/SOC-2/commit/4026f853893852e4880192fe79a212a406efe4a2) in the exercise itself.

The opportunity is to make a customer commitment reviewable when its supporting facts change. Test that proposition by giving reviewers identical conflicting evidence with different correspondence histories. All should reopen the claim. Only the sent case warrants a correction to the original recipient. Count missed corrections and needless retractions separately.

The exercise sends nothing. Operators must authenticate source records. It supplies neither an audit opinion nor proof of customer receipt.

## Technical breakdown

Each report connects the reviewed revision, the built file and the deployment record. The comparator checks whether the reports agree about the same delivery, then uses the earlier reply status to choose a correction, a hold or a follow-up. The customer draft omits the internal evidence.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/SOC-2/)**

Compare the three inbox choices. Try five and then eight minutes per comparison. Change Eastbank’s record to the original route. Open **Technical**, repeat the same reviewer and then restore two independent approvals. Change the listed file. Watch the effect on Priya’s queue before deciding what she owes Alex. Test what the drivers actually received separately.

<details>
<summary>If both approvals match the listed file, can Eastbank expand straight away?</summary>

The approval record says which file was reviewed. Eastbank must independently check what reached its devices and how the depots performed. Priya can support the narrower statement without deciding for Eastbank.

</details>

**What this check establishes**

The comparison cannot establish which file reached a driver’s device or give an audit opinion.

[Implementation](https://github.com/SafetyMP/SOC-2/blob/0f6ba16f24f3c84d9c81117cf763899e5dfd5ec9/demo/reply.mjs) · [Regression test](https://github.com/SafetyMP/SOC-2/blob/0f6ba16f24f3c84d9c81117cf763899e5dfd5ec9/demo/reply.test.mjs) · [Release comparison](https://github.com/SafetyMP/SOC-2/blob/0f6ba16f24f3c84d9c81117cf763899e5dfd5ec9/demo/release.mjs)
