import Std

namespace Portfolio

structure Entry where
  repo : String
  archived : Bool
deriving DecidableEq, Repr, Inhabited

/-- Permutation enforces multiplicity as well as membership. -/
def covers (cases inventory : List String) : Bool := decide (cases.Perm inventory)

theorem exact_count {cases inventory : List String} (ok : covers cases inventory = true)
    (repo : String) : cases.count repo = inventory.count repo := by
  have perm : cases.Perm inventory := of_decide_eq_true ok
  exact perm.count_eq repo

def require (ok : Bool) (message : String) : IO Unit :=
  unless ok do throw (IO.userError message)

def parseEntry (line : String) : IO Entry := do
  match line.splitOn "\t" with
  | [repo, "true"] => return ⟨repo, true⟩
  | [repo, "false"] => return ⟨repo, false⟩
  | _ => throw (IO.userError ("Malformed public inventory row: " ++ line))

/-- Extract inline link targets from the field guide's case sections. -/
def targets (caseText : String) : List String :=
  ((caseText.splitOn "](").drop 1).map fun part => (part.splitOn ")").head!

def sourceRepo (url : String) : Option String := do
  let base := "https://github.com/SafetyMP/"
  guard (url.startsWith base)
  return (((url.drop base.length).toString.splitOn "/").head!.splitOn "#").head!

def labeledTargets (caseText label : String) : List String :=
  ((caseText.splitOn ("[" ++ label ++ "](")).drop 1).map fun s => (s.splitOn ")").head!

def checkCase (inventory : List Entry) (caseText : String) : IO String := do
  let title := (caseText.splitOn "\n").head!
  let [repo] := ((targets caseText).filterMap sourceRepo).eraseDups
    | throw (IO.userError (title ++ " must cite one owning repository"))
  let some entry := inventory.find? (·.repo == repo)
    | throw (IO.userError (title ++ " cites a repository outside the inventory: " ++ repo))
  let demos := labeledTargets caseText "Published demo" ++ labeledTargets caseText "Standalone demo"
  let guides := labeledTargets caseText "Technical guide"
  if entry.archived then
    require (demos.isEmpty && guides.isEmpty && caseText.contains "archived written case")
      (title ++ " must identify the archived exercise")
  else
    let host := "https://safetymp.github.io/" ++ (if repo == "healthcare-policy" then "Healthcare-Data-Exchange" else repo) ++ "/"
    let [demo] := demos | throw (IO.userError (title ++ " must have one demo"))
    let [guide] := guides | throw (IO.userError (title ++ " must have one technical guide"))
    require (demo.startsWith host && guide.startsWith host && demo != guide)
      (title ++ " needs distinct case and technical links at " ++ host)
    require (labeledTargets caseText "Latest release" == ["https://github.com/SafetyMP/" ++ repo ++ "/releases/latest"])
      (title ++ " needs the owning project’s release page")
    let preview := "demo-previews/" ++ repo ++ ".jpg"
    require ((targets caseText).contains preview && (← System.FilePath.pathExists ("docs" / (preview : System.FilePath))))
      (title ++ " needs a checked-in preview at " ++ preview)
  return repo

/-- Every business case is reached exactly once from the public profile.
    Two exercises can share the same host but must have distinct links. -/
def exactRoutes (listed expected : List String) : Bool :=
  decide expected.Nodup && covers listed expected

#guard exactRoutes ["a#operator", "a"] ["a", "a#operator"]
#guard !exactRoutes ["a", "a"] ["a", "a#operator"]
#guard !exactRoutes ["a", "a"] ["a", "a"]

end Portfolio

open Portfolio in
def main (args : List String) : IO Unit := do
  let inventoryFile ← match args with
    | [] => pure "formal/public-repositories.tsv"
    | [p] => pure p
    | _ => throw (IO.userError "Usage: lean --run formal/Portfolio.lean [inventory.tsv]")
  let rows := ((← IO.FS.readFile inventoryFile).trimAscii.toString.splitOn "\n")
  let inventory ← rows.mapM parseEntry
  let names := inventory.map Entry.repo
  require (names.contains "SafetyMP" && names.Nodup) "Inventory needs the profile and unique repository names"
  let guide ← IO.FS.readFile "docs/demo-field-guide.md"
  let cases ← ((guide.splitOn "\n## ").drop 1).mapM (checkCase inventory)
  let expected := names.filter (· != "SafetyMP")
  let missing := expected.filter (!cases.contains ·)
  let repeated := cases.filter fun r => cases.count r > 1
  require (covers cases expected)
    s!"Field guide coverage mismatch. Missing: {reprStr missing}; repeated: {reprStr repeated}"
  let archived := (inventory.filter fun e => e.repo != "SafetyMP" && e.archived).length
  let archivedNoun := if archived == 1 then "case" else "cases"
  let claim := s!"The field guide covers {cases.length - archived} interactive cases and {archived} archived written {archivedNoun}."
  let profile ← IO.FS.readFile "README.md"
  let published := labeledTargets guide "Published demo" ++ labeledTargets guide "Standalone demo"
  let linked := (targets profile).filter (·.startsWith "https://safetymp.github.io/")
  require (exactRoutes linked published) "Each distinct demo must appear exactly once on the profile"
  require (profile.contains claim) ("Update the profile coverage sentence: " ++ claim)
  IO.println claim
