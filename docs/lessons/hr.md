# Before Alex books the flight

HR ERP · Fictional case · [Try the decision](https://safetymp.github.io/HR-ERP/) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

Alex is about to pay for a flight. The employee portal says 88 hours of paid time off are available. Ten working days cost 80 hours. The manager could start arranging cover. Then HR notices the date on the statement. The extra 16 hours take effect on December 14. Today is December 10. Alex is eight hours short.

Alex’s trip can fit even when the portal selected the wrong statement. A release approver must decide which tests to repeat when an assistant changes more than one part of the process.

In this fictional exercise, the HR lead faces two decisions. What can Alex count on today? Should the portal update reach everyone else? Shorten the trip to nine days and the first answer changes. The second stays the same. An employee with enough leave could still be looking at the wrong statement.

## How the ambition changed

The [first self-service implementation](https://github.com/SafetyMP/HR-ERP/commit/1ee26362470972fa2ecf2801672c9c943dd27472) in May selected the most recent statement by date. A future entry could win. That month’s [customer migration plan](https://github.com/SafetyMP/HR-ERP/commit/52a31e65a39230a1ade79954d7ff1181b3a3dd88) contemplated replacing BambooHR and a payroll portal for routine work. It set acceptance criteria. It documented no customer migration.

That ambition put the project up against established workflows. [Microsoft Dynamics 365](https://learn.microsoft.com/en-us/dynamics365/human-resources/hr-app) already lets employees see balances and request leave. [Frappe HR](https://docs.frappe.io/hr/leave-application) applies allocation and balance rules and routes requests for approval.

The [September pivot](https://github.com/SafetyMP/HR-ERP/commit/867625db14e230b61361ac94fa263d9d718e1ee4) made oversight of agent-written changes the teaching objective. December’s [service fix](https://github.com/SafetyMP/HR-ERP/commit/3224f142084e164a017d0dfaec4839a0383cf229) now excludes future statements. The [travel case](https://github.com/SafetyMP/HR-ERP/commit/0076cfa76b9c6ed171f5767caade5241edd4afce) lets reviewers reproduce the earlier failure. Nothing in the history establishes that an employee actually lost money.

## Who owns the next decision?

Employees should be able to act on what the portal tells them. That gives an HR director a reason to fund a release review. HR defines what counts at the instant of the read. Quality assurance replays the same statements against the proposed change and checks the effective date even when the hours match. The release owner decides whether to ship. The manager separately decides whether to approve leave.

Test that division of work with matched changes. Have reviewers use their usual checklist on half and the replay on half, alternating the order. Count missed future statements, unnecessary holds and review minutes. If reviewers miss just as many date errors or delay more correct changes, reconsider the extra step.

## Technical breakdown

The service limits the search to the employee’s statements effective at or before the time of the request. It then selects the latest eligible statement. The exercise compares that rule with a lookup that can select a future row. The release check also considers which statement supplied the number.

**Reproduce the decision**

**[Run the interactive check](https://safetymp.github.io/HR-ERP/)**

Choose nine days. Check Alex’s statement and compare the corrected lookup with the original. In **Technical review**, request the source trace on either side of noon. Return to Alex’s trip. Review the corrected update and try releasing it. Exchange the order of the two managers’ decisions. Who covers the shift now? Limit the change to the balance lookup and try holding it.

<details>
<summary>If Alex has enough hours, should this update go live?</summary>

Nine days require exactly 72 hours. Alex may have enough time even when the portal reads a future statement. A corrected lookup also leaves changes to manager approvals or pay processing untested.

</details>

**What this check establishes**

These checks cover selection of the statement and the review decision. Leave accrual, manager approval and payroll accuracy require separate checks.

[Implementation](https://github.com/SafetyMP/HR-ERP/blob/fed2ce50e9425115687ca3a6674bfe2e34d3f603/lib/pto/effective-statement.ts) · [Regression test](https://github.com/SafetyMP/HR-ERP/blob/fed2ce50e9425115687ca3a6674bfe2e34d3f603/tests/unit/pto-summary-effective.test.ts) · [Planner replay](https://github.com/SafetyMP/HR-ERP/blob/fed2ce50e9425115687ca3a6674bfe2e34d3f603/tests/demo/leave-planner.spec.ts)
