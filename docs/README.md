# SafetyMP portfolio guide

[Profile and project directory](../README.md) · [All cases](demo-field-guide.md)

## Explore a workflow

The field guide pairs each decision with a demo or written exercise, a technical explanation, and the project source. Start with a task you recognize.

| Area | Example decisions |
| --- | --- |
| Operations | [Check an order](demo-field-guide.md#buying-parts-for-production) · [Explain a partial shipment](demo-field-guide.md#answering-a-customer-about-a-shipment) · [Hand off a repair](demo-field-guide.md#handing-a-safety-repair-to-the-next-shift) |
| Finance and people | [Review a leave balance](demo-field-guide.md#checking-a-change-to-the-leave-portal) · [Review a funding alert](demo-field-guide.md#timing-payments-ahead-of-a-funding-meeting) · [Prepare an invoice](demo-field-guide.md#preparing-a-client-invoice) |
| Healthcare | [Match a referral](demo-field-guide.md#tracking-a-specialists-reply) · [Review a disclosure](demo-field-guide.md#choosing-what-a-study-team-may-receive) · [Check a withdrawal](demo-field-guide.md#verifying-a-withdrawal-at-the-gateway) |
| Platforms and assurance | [Check restart authority](demo-field-guide.md#coordinating-a-customer-credit-across-teams) · [Check release approval](demo-field-guide.md#answering-a-customer-about-release-approval) · [Investigate a tool decision](demo-field-guide.md#investigating-a-disputed-tool-decision) |

The [release artifact exercise](demo-field-guide.md#reviewing-a-changed-release-artifact) comes from the archived Corporate/Site Harness. You can work through it without installing the harness.

## Review the evidence

- [Walkthrough review](reviews/audience-audit.md) records what reviewers observed and which questions still need a participant study.
- [Lean coverage](lean-coverage.md) describes the behavior checked in each project at the recorded review date.
- [Source notes](portfolio-sources.md) date the inventory and explain how the cases were selected.
- [Screenshots](demo-previews/) illustrate the cases. [Packaged previews](review-builds/) preserve earlier builds with source revisions and licenses. Use the field guide for published demos.

## Maintain the directory

Follow the [contribution guide](../CONTRIBUTING.md). With Elan installed, run the following from the repository root to compare the field guide, profile counts, and local previews with the recorded inventory.

```sh
lean -DwarningAsError=true --run formal/Portfolio.lean
```

The [verification guide](../formal/README.md) also covers the live GitHub inventory and the source revisions behind the packaged previews.
