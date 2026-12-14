# Which package should reach the approver?

Corporate/Site Harness · Fictional case · [Try the archived exercise](../demo-field-guide.md#reviewing-a-changed-release-artifact) · [Technical breakdown](#technical-breakdown) · [Investment meeting](README.md#would-you-fund-the-next-month) · [All stories](README.md)

Ten minutes remain in a customer’s deployment window. Two packages have the same name. One has changed since testing. If the release manager forwards both, the customer could get an untested change. If the team repeats every check on both, it could lose the window. Which package merits the approver’s time?

A faster release is valuable only when the reviewer can establish what was tested and who checked it.

That fictional choice illustrates a larger question about delegating engineering work. **Who can establish that the work delivered is the work reviewed?** The [first public release](https://github.com/SafetyMP/corporate-site-harness/commit/015f9de53be3115bda2d7a7fcf00690c40aa2f91) separated the people and AI assistants defining acceptance criteria from those implementing changes. A human retained final approval. Separate workspaces made it harder for the assistant writing code to declare its own work finished.

The most revealing turn came three days later. The [record of a failed assumption](https://github.com/SafetyMP/corporate-site-harness/commit/ce9a990696ecaf0e10d8fd58d189d21281f827ca) describes tests passing against a substitute for the actual decision software. The next handoff required evidence from the real evaluator where applicable and a check that the product used it. [Independent review rules](https://github.com/SafetyMP/corporate-site-harness/commit/2f5f0deee527bece9a006d1f7663c199294606c0) restricted producers from signing off their own checks. A [later revision](https://github.com/SafetyMP/corporate-site-harness/commit/f3638c0f8711874339403e96fa07db6e41f31588) took reputation scores out of authorization and removed redundant steps. Even a [successful run in an isolated workspace](https://github.com/SafetyMP/corporate-site-harness/commit/c7b21c8f395135f4734f10d5de8718e4b0691de8) left the required acceptance checks outstanding.

[GitHub can already dismiss approvals when reviewed changes move](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches). [LangGraph supports human oversight during AI work](https://github.com/langchain-ai/langgraph). The useful idea here is carrying the identity of the work and the independence of its check across organizational boundaries.

The written exercise puts that tradeoff in a manager’s hands. Package A needs fresh evidence. For B, the reviewer must confirm the full file fingerprint, the intended version and the remaining checks before seeking approval. A matching fingerprint cannot rescue an irrelevant test.

Keep this [archived reference](https://github.com/SafetyMP/corporate-site-harness/commit/bb6a1ae9389c5bfc7ef1e271739e1f73c11e41fb) for design review. Replay changed, identical and incorrectly tested packages against current practice. Count unsupported approvals, unnecessary repeats and reviewer minutes. If existing controls catch the same mistakes with less work, keep them. The exercise establishes no deployment authority or measured savings.

## Technical breakdown

The archived handoff records which checks apply and references the evidence used in review. A digest is a fingerprint of the file contents. Comparing it with the reviewed version can expose a changed package even if the filename stayed the same. The written exercise uses shortened fingerprints.

**Reproduce the decision**

Compare packages A and B in the written exercise. Check the full fingerprint, which evaluator ran, and whether the handoff is current before sending either package for review.

<details>
<summary>Change just the evaluator. The fingerprint matches, but only a substitute implementation ran. Would you proceed?</summary>

Hold the handoff. Matching file contents cannot repair a test of the wrong evaluator. Request a check against the actual decision software and verify that the product uses it. A human still owns the release.

</details>

**What this check establishes**

The archived design is available for study. A matching digest cannot establish that the right test ran or replace human authorization.

[Implementation](https://github.com/SafetyMP/corporate-site-harness/blob/bb6a1ae9389c5bfc7ef1e271739e1f73c11e41fb/src/corp_harness/site_gate_oracles.py) · [Regression test](https://github.com/SafetyMP/corporate-site-harness/blob/bb6a1ae9389c5bfc7ef1e271739e1f73c11e41fb/tests/test_site_gate_oracles.py) · [Archived design](https://github.com/SafetyMP/corporate-site-harness/blob/bb6a1ae9389c5bfc7ef1e271739e1f73c11e41fb/docs/HOW_IT_WORKS.md)
