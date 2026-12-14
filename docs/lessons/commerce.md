# The price of an early promise

Commerce Reliability Kit · Fictional case · [Try the decision](https://safetymp.github.io/commerce-reliability-kit/) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

Mina needs five lamps for tonight’s café opening. At 10:08, the packing team corrects the carton count from five to three. The old count reaches the shop last. If Mina trusts the email waiting in North Quay Lighting’s outbox, she may lose her chance to collect the other two lamps. The shop manager has four drafts to review. Should everyone wait while the team sorts out Mina’s order?

Mina needs five lamps for opening night. A faster notice helps only while she can still change her plans. Try giving her an answer before deciding which other customers should have to wait.

## How the question changed

The [first public toolkit](https://github.com/SafetyMP/commerce-reliability-kit/commit/5826180c512fa6880bf55a94f2921d920d097a07) gave integration engineers 24 synthetic cases to reproduce order and inventory failures. Its browser demo ran a smaller evaluator. One subtlety matters for an executive reading a test report. A test can pass precisely because the software caught an unfinished order.

November’s [inventory experiment](https://github.com/SafetyMP/commerce-reliability-kit/commit/a0e1c8e676f3af7f30159e1028158d04117a20e9) asked how much stock to offer online while counter customers competed for it. The [return to fulfillment](https://github.com/SafetyMP/commerce-reliability-kit/commit/c9e714a186aa1ed06ca02d9572646fbc15f887d2) moved the decision back to an order already accepted. That distinction changes who can help. A planner can ration future sales. Mina needs someone to find her lamps now.

The [shift handoff](https://github.com/SafetyMP/commerce-reliability-kit/commit/9897d5d3a40a8e753667da1bf68736d5b6c335bc) gave support and engineering a common account of what remained open. The [carton replay](https://github.com/SafetyMP/commerce-reliability-kit/commit/86ffc950f4362006138aae62e32eedb71ab4cee1) exposed how a later arrival can carry an older count. [Shopify documents this ordering problem](https://shopify.dev/docs/apps/build/webhooks) and [tracks remaining quantities by order line](https://shopify.dev/docs/api/admin-graphql/latest/objects/FulfillmentOrderLineItem).

## What a manager can test

In the [redesigned outbox](https://github.com/SafetyMP/commerce-reliability-kit/commit/f4b2e17cdb9122a563fc7feca22a3600d30feaa3), sending everything makes three unsupported promises. Holding everything delays Oak House, whose duplicate messages describe one complete shipment. Checking each order releases that update. Packing investigates Mina’s two lamps and Studio West’s canceled handoff. The integration owner retrieves a missing page before support quotes Linden Books a balance.

The opportunity is to keep routine promises moving while routing each exception to someone who can resolve it. Ask operations to replay a week of historical drafts, verify the handoffs independently and compare incorrect notices, avoidable delays and staff minutes. Reverse the arrival order for Mina. If her balance changes, the rule fails its first test.

The exercise sends nothing. A shop’s handoff record cannot establish delivery or demonstrate savings.

## Technical breakdown

The notice check looks for one fulfillment result matching the source and order. It uses the remaining quantity on each order line. A surplus on one line cannot cancel a shortage on another. Incomplete evidence leaves the balance unknown. The outbox applies the selected policy to each order independently.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/commerce-reliability-kit/)**

Ask packing about the missing lamps. Review all four notices. In **Technical evidence**, reverse the carton messages and then remove a page. The corrected quantity survives reversed arrival. The missing page makes the balance unknown. Restore it and return to Jo’s reply.

<details>
<summary>Does one disputed order justify stopping the entire outbox?</summary>

Oak House has a complete handoff. Holding its notice delays a valid update. Sending all four gives three customers an unsupported promise. The shop can test a rule for handling exceptions without changing every shipment.

</details>

**What this check establishes**

The rule evaluates a captured carrier handoff. It cannot authenticate the original scan or establish delivery to the café.

[Implementation](https://github.com/SafetyMP/commerce-reliability-kit/blob/9710c7d9f9e849dbf944ef3653224762f6ba3f8c/packages/core/notice.ts) · [Regression test](https://github.com/SafetyMP/commerce-reliability-kit/blob/9710c7d9f9e849dbf944ef3653224762f6ba3f8c/apps/demo/tests/outbox.test.ts) · [Outbox model](https://github.com/SafetyMP/commerce-reliability-kit/blob/9710c7d9f9e849dbf944ef3653224762f6ba3f8c/apps/demo/src/outbox.ts)
