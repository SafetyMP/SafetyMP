# The second between permission and purchase

Agentic Process Safety · Fictional case · [Try the decision](https://safetymp.github.io/Agentic-Process-Safety/#/study) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

Assembly needs 24 bearings by Thursday morning. Finance approved quote A. At second 58 the purchasing agent sees that quote. At second 59 the supplier’s terms have changed. Approval still has a second to run. A purchasing director deciding how much authority to delegate has two ways to disappoint the plant. Release the revised terms without agreement, or send every routine order back to an already busy buyer.

Purchasing has two ways to protect Thursday’s run. A buyer can check every order again, or the existing system can return just the exceptions. Try both before deciding what discretion an AI assistant should have.

The [first public simulator](https://github.com/SafetyMP/Agentic-Process-Safety/commit/b2cae532b350b402b592a2aef522f134802cf226) offered a map of purchasing roles, 96 unverified findings and 16 authored scenarios. Its [research statement](https://github.com/SafetyMP/Agentic-Process-Safety/commit/4614d5abeb8bb1094f7110f857d2343575480000) asked whether managing risk could keep collaboration practical. The [bearings case](https://github.com/SafetyMP/Agentic-Process-Safety/commit/89c7389fb84d37e2119c764da7eab571f4db02a9) gave that ambition a deadline and someone accountable for the answer.

Approval itself is familiar. [OpenAI’s Agents SDK](https://openai.github.io/openai-agents-python/human_in_the_loop/) lets a team pause an action, collect a decision and resume. [Oracle Procurement](https://docs.oracle.com/en/cloud/saas/procurement/26b/oaprc/change-orders.html) keeps the approved purchasing document in force while a change awaits review. APS gives purchasing and engineering a way to ask together whether the resumed action still matches what Finance approved.

A [timing experiment](https://github.com/SafetyMP/Agentic-Process-Safety/commit/43c2aa3f6777db583ecb7631d723d2623ceb5e3e) exposed a second problem. In a separate test with unchanged terms, the gateway checked permission one second before expiry. After the simulated clock advanced two seconds, the system recorded a mock order. A [proposed final check](https://github.com/SafetyMP/Agentic-Process-Safety/commit/c521a36f1bd7796569e249d9f2e4c2f1824509d4) would hold that request. It cannot erase the recorded action. The buyer must investigate before retrying.

The [redesigned purchasing desk](https://github.com/SafetyMP/Agentic-Process-Safety/commit/91927e50a1d09bfdb1b97e7f5647e4745fefdc40) compares three rules on eleven constructed orders. Checking only at entry would let three invalid cases and two unresolved ones proceed. Stopping everything delays both valid orders. Checking again at release keeps both moving and separates the cases needing investigation.

Before expanding authority, have purchasing define the expected action on each case and engineering [compare both versions order by order](https://github.com/SafetyMP/Agentic-Process-Safety/commit/b70a57c4459a45217ea7d48c29748726cf2f5435). Reject a change that catches expiry but newly misses a revised quote, even if the total errors are unchanged. The examples measure behavior on chosen cases. They establish neither real supplier commitments nor production failure rates.

## Technical breakdown

The simulator evaluates the same eleven orders twice. It pairs each decision at entry with the selected rule’s decision on the same order ID. The release check compares the approved terms, the terms at dispatch, the expiry time and any earlier supplier action. An uncertain prior action calls for reconciliation before retrying.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/Agentic-Process-Safety/#/study)**

Decide whether to proceed when the quote changes. Test the three rules and select order 09. In **Technical workspace**, clear the prior commitment in the trial and move dispatch to 60 seconds. Approval has expired. Reset the inputs to see why an already recorded order still needs investigation.

<details>
<summary>If every order goes back to a buyer, which valid purchase risks arriving late?</summary>

The blanket hold delays both valid orders in the eleven examples. Review the need date and reserved stock before assuming a delayed order will stop the line. The purchasing team can test the same rule in its existing system.

</details>

**What this check establishes**

The score compares modeled decisions with expected answers. The separate timing experiment records a mock supplier action. Neither establishes how a live supplier would respond.

[Implementation](https://github.com/SafetyMP/Agentic-Process-Safety/blob/eb1a127e7a2babcc4ad20270920adf21fb3047e2/apps/aps-demo/src/domain/orderDesk.ts) · [Regression test](https://github.com/SafetyMP/Agentic-Process-Safety/blob/eb1a127e7a2babcc4ad20270920adf21fb3047e2/apps/aps-demo/src/domain/orderDesk.test.ts) · [Dispatch rules](https://github.com/SafetyMP/Agentic-Process-Safety/blob/eb1a127e7a2babcc4ad20270920adf21fb3047e2/apps/aps-demo/src/domain/dispatchBoundary.ts)
