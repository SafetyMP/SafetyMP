# Checking field guide coverage

A reader should find one case for every public SafetyMP project, plus the account profile itself. From the root of this checkout, run `lean --run formal/Portfolio.lean` with Elan. It reads the actual field guide, its local previews, the coverage sentence in the README and the December 8, 2026 inventory snapshot.

For a current comparison, replace the inventory input with the public GitHub listing.

```sh
gh api --paginate 'users/SafetyMP/repos?type=owner&per_page=100' \
  --jq '.[] | select(.visibility == "public") | [.name, .archived] | @tsv' > /tmp/safetymp-public.tsv
lean --run formal/Portfolio.lean /tmp/safetymp-public.tsv
```

The check parses the inline links in each level-two case section. Each active case needs a source repository, distinct demo and technical-guide URLs under its expected project site, and a checked-in preview. The healthcare-policy exercise shares the Healthcare Data Exchange site. Archived entries need an archived written case. The source repository names must match the inventory with multiplicity. Lean proves that this comparison preserves the number of appearances of every repository. Pull requests check both the snapshot and GitHub's public inventory. Update the snapshot and guide together when the portfolio changes.

The checker validates link targets as text. Live availability, rendered behavior, business outcomes and proofs within the linked projects require their own evidence.
