# Checking field guide coverage

A reader should find one case for every public SafetyMP project, plus the account profile itself. From the root of this checkout, run `lean --run formal/Portfolio.lean` with Elan. It reads the actual field guide, its local previews, the coverage sentence in the README and the December 8, 2026 inventory snapshot.

For a current comparison, replace the inventory input with the public GitHub listing.

```sh
gh api --paginate 'users/SafetyMP/repos?type=owner&per_page=100' \
  --jq '.[] | select(.visibility == "public") | [.name, .archived] | @tsv' > /tmp/safetymp-public.tsv
lean --run formal/Portfolio.lean /tmp/safetymp-public.tsv
```

The check parses the inline links in each level-two case section. Each active case needs a source repository, a demo on its expected project site, a written technical guide in its own repository, and a checked-in preview. The healthcare-policy exercise shares the Healthcare Data Exchange site. Archived entries need an archived written case. The source repository names must match the inventory with multiplicity. Lean proves that this comparison preserves the number of appearances of every repository. Pull requests check both the snapshot and GitHub's public inventory. Update the snapshot and guide together when the portfolio changes.

The story index and guide must each link every case story once. Each story must point to the same case as the guide and cite a revision of its own project. The check verifies the link patterns. Confirm the underlying evidence by reading the referenced revision.

Every story includes a technical breakdown with reproduction steps, scope and distinct implementation and test links pinned to the same project revision. The index and guide both point directly to it. Each active technical section links back to the same interactive exercise. The stories include a question a reader can expand and a route to the investment decision. The check verifies link structure and the presence of these sections. Browser testing is required to establish that the simulation responds to a changed input. Fetch the referenced files separately to confirm that they exist and explain the decision.

The profile check preserves the November 30 positioning and opening purpose above the direct demo directory. Each demo needs a list entry before the optional biography. The four principles remain available inside the profile. It guards against an example accidentally replacing the introduction. For an intentional change to the author’s positioning, update the corresponding phrases in `hasPositioning` alongside the profile. This text check cannot assess the quality of the narrative.

The profile must list each distinct case URL exactly once, including the operator exercise on the shared healthcare site. The release link must point to the repository that owns the case. Regression examples reject duplicate URLs and a missing second exercise. The checker validates link targets as text. Live availability, rendered behavior, business outcomes and proofs within the linked projects require their own evidence.

Run `lean --run formal/PreviewSources.lean` with read access to the public GitHub API to check the source notes in `docs/archive/builds/`. Each packaged preview must cite its own repository. For every source pair, the checker asks GitHub for the commits in the cited pull request and checks the full recorded hash against that list. A preview can cite more than one project. For example, the healthcare-policy preview also cites the exchange that builds the browser case. This check establishes source-review membership. Reproducing the packaged HTML from those inputs is a separate step.
