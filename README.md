# Sage Hart | SafetyMP

**A production line needs 24 bearings by Thursday. Finance approved the order. The supplier has since changed the quote.** If the purchasing agent waits, assembly could stop. If it sends the order, the buyer could be committed to terms nobody reviewed.

[Take the buyer’s seat](https://safetymp.github.io/Agentic-Process-Safety/#/study) and decide what the agent may send. Then compare your decision with the rule the software applies.

I worked in operations and risk management across logistics, manufacturing and life sciences. Now I’m pursuing my MBA at Washington University’s Olin Business School (Class of 2027). I build open-source software to explore how teams make decisions when the records they rely on change.

## Try a case

The field guide covers 12 interactive cases and 1 archived written case. Each uses fictional records. Pick a role and make a call. Each interactive case includes a comparison you can try with a familiar tool, from a spreadsheet to a signed decision log.

- **Service desk** · A café needs five lamps tonight. The store says the order shipped. [What can you promise the owner?](https://safetymp.github.io/commerce-reliability-kit/)
- **Project accounting** · A client reduced its sign-off after two managers drafted invoices. [Which drafts need review?](https://safetymp.github.io/Professional-Service-Automation/)
- **Release engineering** · A customer is deciding whether to expand a rollout. [Can you confirm the file they received was reviewed?](https://safetymp.github.io/SOC-2/#release)

[Browse all cases](docs/demo-field-guide.md) · [Documentation and review notes](docs/README.md)

## Already have a test in mind?

Start with the fictional examples below. The linked instructions show what you can run locally and which inputs the checker accepts.

| Your question | Try a disagreement | Reproduce it locally |
| --- | --- | --- |
| Did a rule change move a purchasing error to a different order? | [Compare two runs](https://safetymp.github.io/Agentic-Process-Safety/#/study?section=case-runs) | [Results on the same 11 orders](https://github.com/SafetyMP/Agentic-Process-Safety/blob/main/docs/DISPATCH_BOUNDARY_EVALUATION.md#compare-two-runs) |
| Would a ticket let a restart run after a stop? | [Compare approval rules](https://safetymp.github.io/CorpOS/#approval-check) | [CSV of outcomes on 288 simulated histories](https://github.com/SafetyMP/CorpOS/blob/main/docs/guides/approval-replay.md#compare-another-rule) |
| Has a credit actually reduced the excess on an invoice? | [Open the correction file](https://safetymp.github.io/Professional-Service-Automation/?order=RD-07) | [Read-only billing register](https://github.com/SafetyMP/Professional-Service-Automation/blob/main/docs/exception-queue.md#run-locally) |
| Did two training groups make different mistakes despite equal scores? | [Compare referral practice](https://safetymp.github.io/Asclepius/referral-training/compare/) | [Responses to the fictional packets](https://github.com/SafetyMP/Asclepius/blob/main/docs/REFERRAL_TRANSFER.md#run-a-local-comparison) |
| Has anything arrived since the last shift review? | [Refresh the shift file](https://safetymp.github.io/Autonomous-EHS-Management/#/case?section=refresh) | [Signed-in verification forms](https://github.com/SafetyMP/Autonomous-EHS-Management/blob/main/docs/shift-evidence.md#check-again-while-drafting-verification-notes) |

## Project directory

Choose a decision to open the exercise or a project name for its setup, tests and limitations. Connected applications and reference services have separate setup requirements.

| Project | What you can investigate |
| --- | --- |
| [Agentic Process Safety](https://github.com/SafetyMP/Agentic-Process-Safety) | [Can the agent order on changed terms?](https://safetymp.github.io/Agentic-Process-Safety/#/study) |
| [Commerce Reliability Kit](https://github.com/SafetyMP/commerce-reliability-kit) | [Does one shipment account for all five lamps?](https://safetymp.github.io/commerce-reliability-kit/) |
| [Autonomous EHS Management](https://github.com/SafetyMP/Autonomous-EHS-Management) | [Which shift notes still apply when the conveyor is loaded?](https://safetymp.github.io/Autonomous-EHS-Management/) |
| [HR ERP](https://github.com/SafetyMP/HR-ERP) | [Is the portal showing hours Alex can use today?](https://safetymp.github.io/HR-ERP/) |
| [Financial Digital Twin](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance) | [Should Treasury’s new file change the funding briefing?](https://safetymp.github.io/Financial-Digital-Twin-Compliance/) |
| [Professional Service Automation](https://github.com/SafetyMP/Professional-Service-Automation) | [Which drafts depend on an earlier client sign-off?](https://safetymp.github.io/Professional-Service-Automation/) |
| [Asclepius](https://github.com/SafetyMP/Asclepius) | [Which referral does the specialist’s letter answer?](https://safetymp.github.io/Asclepius/) |
| [Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange) | [Which fields can the study coordinator receive?](https://safetymp.github.io/Healthcare-Data-Exchange/) |
| [healthcare-policy](https://github.com/SafetyMP/healthcare-policy) | [What did the gateway return after withdrawal?](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) |
| [CorpOS](https://github.com/SafetyMP/CorpOS) | [Do two votes authorize a shared billing restart?](https://safetymp.github.io/CorpOS/#approval) |
| [SOC-2](https://github.com/SafetyMP/SOC-2) | [Do the approvals cover the deployed file?](https://safetymp.github.io/SOC-2/#release) |
| [FidusGate](https://github.com/SafetyMP/FidusGate) | [Can a signed denial tell us who changed a file?](https://safetymp.github.io/FidusGate/#/case) |
| [Corporate/Site Harness](https://github.com/SafetyMP/corporate-site-harness) **(archived)** | [Can the team reuse a check after a file changes?](docs/demo-field-guide.md#reviewing-a-changed-release-artifact) |

## Evidence and contributions

The [project checks](docs/lean-coverage.md) describe what each Lean model establishes and where reviewers still need operational evidence. A passing check alone cannot establish production readiness or certification.

For a project question or change, use the links in its repository. Report vulnerabilities privately through the affected project’s security policy. For this profile, see [Contributing](CONTRIBUTING.md), [Security](SECURITY.md), and the [Apache 2.0 license](LICENSE). Each project retains its own terms.

[LinkedIn](https://www.linkedin.com/in/sage-hart-csp) · [Hugging Face](https://huggingface.co/SafetyMP) · [Inventory reviewed December 13, 2026](docs/portfolio-sources.md)
