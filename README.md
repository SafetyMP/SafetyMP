# Sage Hart | SafetyMP

**Business Transformation · AI Strategy · Operational Performance**

I build in public to explore how technology can improve the way organizations work.

My background in operations and risk management across logistics, manufacturing, and life sciences taught me that better outcomes often start by questioning familiar processes. I'm now pursuing my MBA at Washington University's Olin Business School (Class of 2027) and working on AI-enabled business transformation.

What interests me about AI is not simply automating existing work, but reconsidering why we do it that way in the first place. This portfolio explores those questions through open-source prototypes, experiments, and practical business scenarios.

## Explore the portfolio

The field guide covers 12 interactive cases and 1 archived written case. [How Lean checks coverage](formal/README.md) · [Lean checks by project](docs/lean-coverage.md)

Start with the business decision, then follow the evidence into the implementation. The [demo field guide](docs/demo-field-guide.md) connects operational scenarios to the underlying technical work.

| Business problem | Where to start |
| --- | --- |
| Supply chain and purchasing decisions | [Agentic Process Safety](https://github.com/SafetyMP/Agentic-Process-Safety) |
| Service and fulfillment reliability | [Commerce Reliability Kit](https://github.com/SafetyMP/commerce-reliability-kit) |
| Financial performance and liquidity risk | [Financial Digital Twin](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance) |
| Operational readiness and corrective actions | [Autonomous EHS Management](https://github.com/SafetyMP/Autonomous-EHS-Management) |
| AI decision authority and governance | [FidusGate](https://github.com/SafetyMP/FidusGate) |
| Cross-functional coordination | [CorpOS case](docs/demo-field-guide.md#coordinating-a-customer-credit-across-teams) |

## Featured projects

### Agentic Process Safety

A buyer needs bearings for Thursday’s assembly. Compare what happens when a purchasing agent reaches the supplier with a different stock check, quote or approval time. The recorded trials use a fixed model and synthetic orders. [Explore the buyer’s decision](docs/demo-field-guide.md#buying-parts-for-production) · [Source](https://github.com/SafetyMP/Agentic-Process-Safety)

### Commerce Reliability Kit

A café owner needs five lamps for dinner service. The service desk sees a shipping notice. The kit matches ordered and packed quantities for each item so the desk can tell the customer what is accounted for and what still needs confirmation from the packing bench. [Open Jo’s order file](docs/demo-field-guide.md#answering-a-customer-about-a-shipment) · [Source](https://github.com/SafetyMP/commerce-reliability-kit)

### Financial Digital Twin

A delayed transfer puts three payments in competition for cash. The treasury desk can replay two release times on the same synthetic ledger to see who would be paid late. A separate risk review traces the figures behind a 30-day liquidity alert before the funding meeting. [Join Northstar’s funding meeting](docs/demo-field-guide.md#timing-payments-ahead-of-a-funding-meeting) · [Source](https://github.com/SafetyMP/Financial-Digital-Twin-Compliance)

### Autonomous EHS Management

Maintenance has installed a conveyor guard. Before a reviewer closes the action, the next shift needs to know which working conditions anyone observed. The application links the near miss, named owner and dated observations so the reviewer can ask for a specific field check. [Follow the shift handoff](docs/demo-field-guide.md#handing-a-safety-repair-to-the-next-shift) · [Source](https://github.com/SafetyMP/Autonomous-EHS-Management)

### FidusGate

A customer fix is on hold after a coding assistant requested an edit to its permissions file. The release lead can check the forwarded decision against a signed gateway receipt, then ask the repository owner for evidence of what happened to the file. [Investigate the disputed decision](docs/demo-field-guide.md#investigating-a-disputed-tool-decision) · [Source](https://github.com/SafetyMP/FidusGate)

## Explore healthcare and life sciences

[Open the demo field guide](docs/demo-field-guide.md) to choose a role, inspect a case file and try a decision. These three cases explore how healthcare teams coordinate work while respecting information boundaries. Choose the handoff you own.

- **Referral coordinator.** Does the specialist’s letter answer the request your clinic is tracking? [Follow Maya’s referral in Asclepius](docs/demo-field-guide.md#tracking-a-specialists-reply)
- **Data steward.** What information can you send a study team trying to complete its roster? [Open the Healthcare Data Exchange disclosure desk](docs/demo-field-guide.md#choosing-what-a-study-team-may-receive)
- **Exchange operator.** After a patient withdraws consent, what can you tell the privacy officer about the next request? [Open the healthcare-policy operator case](docs/demo-field-guide.md#verifying-a-withdrawal-at-the-gateway)

## More of the portfolio

- **HR systems reviewer.** Decide what to test before releasing a change to an employee’s leave balance. [HR ERP](docs/demo-field-guide.md#checking-a-change-to-the-leave-portal)
- **Project accountant.** Reconcile signed client work with Friday’s draft invoice. [Professional Service Automation](docs/demo-field-guide.md#preparing-a-client-invoice)
- **Platform lead.** Coordinate Support, Finance and the on-call engineer after a missing credit. [CorpOS](docs/demo-field-guide.md#coordinating-a-customer-credit-across-teams)
- **Compliance lead.** Answer a customer asking who approved a particular software release. [SOC-2](docs/demo-field-guide.md#answering-a-customer-about-release-approval)
- **Healthcare and exchange teams.** [Track a specialist’s reply](docs/demo-field-guide.md#tracking-a-specialists-reply) · [Prepare a research disclosure](docs/demo-field-guide.md#choosing-what-a-study-team-may-receive) · [Verify a consent withdrawal](docs/demo-field-guide.md#verifying-a-withdrawal-at-the-gateway)
- **Release reviewer.** Check whether an earlier approval covers the artifact about to ship. [Corporate/Site Harness, archived written case](docs/demo-field-guide.md#reviewing-a-changed-release-artifact)

## How I approach the work

- **Question the process:** identify the outcome the organization needs and challenge assumptions about how the work must be done.
- **Connect business and technology:** translate operational problems into testable workflows, prototypes, and decisions that different teams can understand.
- **Evaluate the evidence:** use tests, records, and explicit uncertainty to examine whether a proposed change actually works.
- **Make improvement sustainable:** consider ownership, operational risk, human judgment, and the ability to adapt alongside the intended business benefit.

In the [field guide](docs/demo-field-guide.md), each case pairs the reader’s decision with a technical guide and a link into the project’s implementation. For example, you can follow a partial shipment through its quantity checks or trace a signed-off project milestone into an invoice transaction.

The repositories span TypeScript/React interfaces, Python tooling, Go services, PostgreSQL, and policy-as-code with OPA/Rego and Cedar. Each project documents its own setup, architecture, checks, and limitations. A passing check supports its stated scope; it does not establish production readiness or certification.

## Connect and contribute

If you're exploring how familiar business problems could be approached differently, I'd enjoy comparing notes. Connect on [LinkedIn (sign-in may be required)](https://www.linkedin.com/in/sage-hart-csp) or explore my model work on [Hugging Face](https://huggingface.co/SafetyMP). For project questions, bugs, and contributions, start with that repository's README and contribution guide. For profile corrections, see [Contributing](https://github.com/SafetyMP/SafetyMP/blob/main/CONTRIBUTING.md); report vulnerabilities through the affected project's [security policy](https://github.com/SafetyMP/SafetyMP/blob/main/SECURITY.md).

Portfolio reviewed **November 23, 2026**. [Source and maintenance notes](docs/portfolio-sources.md) · [Profile license: Apache-2.0](https://github.com/SafetyMP/SafetyMP/blob/main/LICENSE). Each linked project retains its own license and third-party terms.
