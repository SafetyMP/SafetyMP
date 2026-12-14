# Would two more identifiers help anyone finish the work?

Healthcare Data Exchange · Fictional case · [Try the decision](https://safetymp.github.io/Healthcare-Data-Exchange/) · [Technical breakdown](#technical-breakdown) · [All stories](README.md)

Anna has agreed to three uses of her record. A European research coordinator needs a birth date to check an age requirement. A US clinician wants to check a name against a list. The exchange director has a backlog and a tempting compromise. Leave the name out of the US packet and send the two identifiers the rules allow. The clinician could compare record numbers. Would that settle the name match?

In the fictional disclosure queue, reviewing each request prepares three fields and supports one of three tasks. The compromise increases the total to five fields across packets. It still supports just one complete task. A dashboard rewarding fields delivered would count progress. The team with the unresolved name would still be waiting.

The [European Commission’s explanation of data minimisation](https://commission.europa.eu/law/law-topic/data-protection/information-business-and-organisations/principles-gdpr_en) ties the amount of information collected to its purpose. For an exchange director, that raises a practical question before anyone prepares a packet. What can its recipient actually do with it?

## What changed

The [July design](https://github.com/SafetyMP/Healthcare-Data-Exchange/commit/40bfbe66106f887854ff0b6ab5dc45a05f4dcf45) imagined a federated exchange serving multiple regions. An [early implementation](https://github.com/SafetyMP/Healthcare-Data-Exchange/commit/2739e1d0f7916bfa68c75a9cd57efb4f484d96fa) explored exceptions to regional restrictions. October brought a more consequential test. [The gateway began checking consent for every purpose and reporting failed reads](https://github.com/SafetyMP/Healthcare-Data-Exchange/commit/e508cbcac634ea30c724ce5ceef6aed999995685) instead of substituting a sample patient. The team also [separated the original architecture from the running demonstration](https://github.com/SafetyMP/Healthcare-Data-Exchange/commit/431dd0d0413db4eadcc5315ee30054ec2f398f60).

The [November roster case](https://github.com/SafetyMP/Healthcare-Data-Exchange/commit/f351de116d14917dc359434c6cdad7fa6ce980d7) gave a steward responsibility for one decision. [December’s queue](https://github.com/SafetyMP/Healthcare-Data-Exchange/commit/924fd53a2cac2fd35933d07c6b932556a4e6aa4c) asks the director whether that approach works across competing requests. Organizations should be able to cooperate while retaining control of what leaves each one.

## What the second request exposed

The exercise itself exposed a failure in the handoff. In one browser tab, a reviewer prepared a research example and then switched to a different team. The page denied the new request while the old preview still showed the fictional birth date. Nothing was sent. The [correction](https://github.com/SafetyMP/Healthcare-Data-Exchange/commit/95d1dac12c234d78c33f78c7fd7c597da4a041b5) clears the preview when the context changes. Testing each request in a fresh tab would have missed the problem.

## What to fund

Have the requester specify the task, the steward justify each field and the receiving team confirm whether it could finish. Compare this process with a checklist on identical unseen fictional requests. Fund a pilot only if it reduces unnecessary fields or avoidable holds without reducing task completion or increasing review time.

The simulation counts field coverage. It cannot observe completed work, establish legal authority or transmit a patient record.

## Technical breakdown

For each requester and purpose the browser compares the proposed packet with the fields permitted by the synthetic decision. It scores a task only when the required fields are covered. The preview is derived from the active decision and selected fields, and resets when the request context changes.

**Reproduce the decision**

Compare checking each request with leaving out the name. Three fields become five while complete tasks stay at one. In the technical view, stage the research preview, then switch to a denied treatment request in the same tab. The earlier birth date must disappear.

**What this check establishes**

The browser models which fields could be prepared. Actual transmission, recipient use and the connected gateway require separate evidence.

[Implementation](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/95d1dac12c234d78c33f78c7fd7c597da4a041b5/web/src/components/clinical/decision-room.tsx) · [Regression test](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/95d1dac12c234d78c33f78c7fd7c597da4a041b5/web/tests/e2e/decision-room.spec.ts) · [Field preview](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/95d1dac12c234d78c33f78c7fd7c597da4a041b5/web/src/components/clinical/case-evidence.tsx)
