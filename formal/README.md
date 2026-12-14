# Checking field guide coverage

A reader should find one case for every public SafetyMP project, plus the account profile itself. From the root of this checkout, run `lean --run formal/Portfolio.lean` with Elan. It reads the actual field guide, its local previews, the coverage sentence in the README and the December 8, 2026 inventory snapshot.

For a current comparison, replace the inventory input with the public GitHub listing.

```sh
gh api --paginate 'users/SafetyMP/repos?type=owner&per_page=100' \
  --jq '.[] | select(.visibility == "public") | [.name, .archived] | @tsv' > /tmp/safetymp-public.tsv
lean --run formal/Portfolio.lean /tmp/safetymp-public.tsv
```

The check parses the inline links in each level-two case section. Each active case needs a source repository, distinct demo and technical-guide URLs under its expected project site, and a checked-in preview. The healthcare-policy exercise shares the Healthcare Data Exchange site. Archived entries need an archived written case. The source repository names must match the inventory with multiplicity. Lean proves that this comparison preserves the number of appearances of every repository. Pull requests check both the snapshot and GitHub's public inventory. Update the snapshot and guide together when the portfolio changes.

The profile must list each distinct case URL exactly once, including the operator exercise on the shared healthcare site. The release link must point to the repository that owns the case. Regression examples reject duplicate URLs and a missing second exercise. The checker validates link targets as text. Live availability, rendered behavior, business outcomes and proofs within the linked projects require their own evidence.

Run `lean --run formal/PreviewSources.lean` with read access to the public GitHub API to check the source notes in `docs/archive/builds/`. Each packaged preview must cite its own repository. For every source pair, the checker asks GitHub for the commits in the cited pull request and checks the full recorded hash against that list. A preview can cite more than one project. For example, the healthcare-policy preview also cites the exchange that builds the browser case. This check establishes source-review membership. Reproducing the packaged HTML from those inputs is a separate step.
