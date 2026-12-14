import Std

namespace PreviewSources

structure Review where
  repo : String
  number : Nat
  deriving DecidableEq, Repr

structure Source where
  review : Review
  sha : String
  deriving DecidableEq, Repr

/-- A match is an observation about a particular repository and pull request. -/
def accepted (reported observed : List Source) := reported.all fun source => decide (source ∈ observed)

theorem accepted_iff (reported observed : List Source) :
    accepted reported observed = true ↔ ∀ s ∈ reported, s ∈ observed := by
  simp [accepted]

private def safeRepo (s : String) :=
  !s.isEmpty && s.toList.all (fun c => c.isAlphanum || c == '-' || c == '_')

def parsePair (tree pull : String) : Except String Source := do
  let ["https:", "", "github.com", "SafetyMP", repo, "tree", sha] := tree.splitOn "/"
    | throw "expected a pinned source revision"
  let ["https:", "", "github.com", "SafetyMP", owner, "pull", number] := pull.splitOn "/"
    | throw "expected a source pull request"
  let some pr := number.toNat? | throw "invalid pull request number"
  unless safeRepo repo && repo == owner && pr > 0 && number == toString pr do
    throw "source and pull request must identify the same valid repository"
  unless sha.length == 40 && sha.toList.all (fun c => c.isDigit || ('a' ≤ c && c ≤ 'f')) do
    throw "expected a 40-character commit hash"
  return ⟨⟨repo, pr⟩, sha⟩

def pairs : List String → Except String (List Source)
  | [] => .ok []
  | tree :: pull :: rest => do return (← parsePair tree pull) :: (← pairs rest)
  | [_] => .error "unpaired source revision"

def readNote (preview note : String) : Except String (List Source) := do
  let [_, body] := (note.replace "\r\n" "\n").splitOn "\nSource revisions and draft reviews\n"
    | throw "expected one source-revisions section"
  let lines := (body.splitOn "\n").map (·.trimAscii.toString) |>.filter (!·.isEmpty)
  let (links, trailer) := lines.span (·.startsWith "https://")
  if trailer.any (fun line => line.contains "/tree/" || line.contains "/pull/") then
    throw "unexpected source link after the list of reviews"
  let sources ← pairs links
  unless sources.any (·.review.repo == preview) do throw "missing owning repository"
  return sources

-- A separator between the two projects must preserve both claims.
private def samplePair (repo : String) := s!"https://github.com/SafetyMP/{repo}/tree/0123456789abcdef0123456789abcdef01234567\nhttps://github.com/SafetyMP/{repo}/pull/1"
#guard (readNote "mirror" ("Preview\nSource revisions and draft reviews\n" ++
  samplePair "mirror" ++ "\n\n" ++ samplePair "gateway" ++ "\n\nLicenses.")).toOption.map List.length == some 2

def observedFor (review : Review) : IO (List Source) := do
  let query := "query($repo: String!, $number: Int!, $endCursor: String) {
    repository(owner: \"SafetyMP\", name: $repo) {
      pullRequest(number: $number) {
        commits(first: 100, after: $endCursor) {
          nodes { commit { oid } }
          pageInfo { hasNextPage endCursor }
        }
      }
    }
  }"
  let commits ← IO.Process.run {cmd := "gh", args := #["api", "graphql", "--paginate",
    "-f", "query=" ++ query, "-f", "repo=" ++ review.repo, "-F", s!"number={review.number}",
    "--jq", ".data.repository.pullRequest.commits.nodes[].commit.oid"]}
  return (commits.splitOn "\n").filterMap fun sha =>
    if sha.isEmpty then none else some ⟨review, sha⟩

end PreviewSources

open PreviewSources in
def main : IO Unit := do
  let root : System.FilePath := "docs/archive/builds"
  let mut reported : List Source := []
  let mut count := 0
  for entry in ← root.readDir do
    if ← entry.path.isDir then
      unless ← (entry.path / "index.html").pathExists do
        throw (IO.userError s!"{entry.fileName}: missing packaged index.html")
      let note ← IO.FS.readFile (entry.path / "READ-ME.txt")
      match readNote entry.fileName note with
      | .ok sources => reported := sources ++ reported
      | .error reason => throw (IO.userError s!"{entry.fileName}: {reason}")
      count := count + 1
  if reported.isEmpty then throw (IO.userError "No packaged preview sources found")
  let observed := (← (reported.map (·.review)).eraseDups.mapM observedFor).flatten
  unless accepted reported observed do
    throw (IO.userError s!"Unconfirmed preview revisions: {repr (reported.filter (!observed.contains ·))}")
  IO.println s!"Verified {reported.length} source references across {count} packaged previews."
