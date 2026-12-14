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

/-- An implementation link must open the owning project's written guide.
    Earlier simulator entry points used to restart a different case. -/
def writtenGuide (repo url : String) : Bool :=
  url.startsWith ("https://github.com/SafetyMP/" ++ repo ++ "/blob/main/") &&
  url.endsWith ".md" && !url.contains ".." && !url.contains "?" && !url.contains "#"

#guard writtenGuide "A" "https://github.com/SafetyMP/A/blob/main/docs/README.md"
#guard !writtenGuide "A" "https://safetymp.github.io/A/?order=RD-07"
#guard !writtenGuide "A" "https://github.com/SafetyMP/B/blob/main/docs/README.md"

/-- Each case exposes its own technical explanation, source and counterexample. -/
def technicalSection (body repo : String) : Bool := Id.run do
  let [_, detail] := body.splitOn "\n## Technical breakdown\n"
    | return false
  let [source] := labeledTargets detail "Implementation" | return false
  let [test] := labeledTargets detail "Regression test" | return false
  let root := "https://github.com/SafetyMP/" ++ repo ++ "/blob/"
  let rev := ((source.drop root.length).toString.splitOn "/").head!
  return labeledTargets body "Technical breakdown" == ["#technical-breakdown"] &&
    detail.contains "**Reproduce the decision**" && detail.contains "<summary>" && detail.contains "</details>" &&
    detail.contains "**What this check establishes**" &&
    rev.length == 40 && rev.toList.all (fun c => c.isDigit || ('a' ≤ c && c ≤ 'f')) &&
    source.startsWith (root ++ rev ++ "/") && test.startsWith (root ++ rev ++ "/") &&
    source != test

#guard !technicalSection "A business story without implementation evidence" "A"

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
    require (demo.startsWith host && writtenGuide repo guide)
      (title ++ " needs a case at " ++ host ++ " and an implementation guide in " ++ repo)
    require (labeledTargets caseText "Latest release" == ["https://github.com/SafetyMP/" ++ repo ++ "/releases/latest"])
      (title ++ " needs the owning project’s release page")
    let preview := "demo-previews/" ++ repo ++ ".jpg"
    require ((targets caseText).contains preview && (← System.FilePath.pathExists ("docs" / (preview : System.FilePath))))
      (title ++ " needs a checked-in preview at " ++ preview)
  let [story] := (targets caseText).filter (fun u => u.startsWith "lessons/" && u.endsWith ".md")
    | throw (IO.userError (title ++ " needs one business story"))
  require (story.endsWith ".md" && !story.contains "..") ("Invalid story path " ++ story)
  let body ← IO.FS.readFile ("docs" / (story : System.FilePath))
  require (labeledTargets caseText "Technical breakdown" == [story ++ "#technical-breakdown"])
    (title ++ " must link to its own technical breakdown")
  require (technicalSection body repo) (title ++ " needs a technical section and distinct source and test links at the same revision")
  let expectedLink := if entry.archived then "../demo-field-guide.md#reviewing-a-changed-release-artifact"
    else demos.head!
  let trial := labeledTargets body "Run the interactive check"
  let expectedTrial := if entry.archived then [] else [expectedLink]
  require (trial == expectedTrial && body.contains "[Investment meeting](README.md#would-you-fund-the-next-month)")
    (title ++ " must connect the technical trial and the investment meeting")
  require ((targets body).filter (fun u => u.startsWith "https://safetymp.github.io/" ||
      u.startsWith "../demo-field-guide.md#") == [expectedLink] ++ expectedTrial)
    (title ++ " must open its own case from the story")
  require ((targets body).any (·.startsWith ("https://github.com/SafetyMP/" ++ repo ++ "/commit/")))
    (title ++ " needs a primary source from its project history")
  return repo

/-- Every business case is reached exactly once from the public profile.
    Two exercises can share the same host but must have distinct links. -/
def exactRoutes (listed expected : List String) : Bool :=
  decide expected.Nodup && covers listed expected

#guard exactRoutes ["a#operator", "a"] ["a", "a#operator"]
#guard !exactRoutes ["a", "a"] ["a", "a#operator"]
#guard !exactRoutes ["a", "a"] ["a", "a"]

/-- Keep the author's purpose visible, with the full method in the profile. -/
def hasPositioning (s : String) : Bool :=
  let opening := (s.splitOn "\n## ").head!
  opening.contains "**Business Transformation · AI Strategy · Operational Performance**" &&
    opening.contains "I build in public to explore how technology can improve the way organizations work." &&
    s.contains "## How I approach the work" &&
    ["Question the process", "Connect business and technology", "Evaluate the evidence",
     "Make improvement sustainable"].all (fun phrase => s.contains ("**" ++ phrase))

#guard !hasPositioning "# SafetyMP\n\n## Explore the portfolio"

/-- Every case belongs in the visible directory, above the optional biography. -/
def directDirectory (profile : String) (expected : List String) : Bool := Id.run do
  let [opening, rest] := profile.splitOn "\n## Choose a demo\n" | return false
  let directory := (rest.splitOn "<details").head!
  let rows := (directory.splitOn "\n").filter (·.startsWith "- [")
  let demos := (targets (String.intercalate "\n" rows)).filter (·.startsWith "https://safetymp.github.io/")
  return !opening.contains "<details" && !opening.contains "## " &&
    rows.length == expected.length && exactRoutes demos expected

#guard directDirectory "# Title\n## Choose a demo\n- [Run](https://safetymp.github.io/A/)" ["https://safetymp.github.io/A/"]
#guard !directDirectory "# Title\n## Choose a demo\n<details>\n- [Run](https://safetymp.github.io/A/)" ["https://safetymp.github.io/A/"]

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
  let stories := (targets guide).filter (fun u => u.startsWith "lessons/" && u.endsWith ".md" && u != "lessons/README.md")
  let index ← IO.FS.readFile "docs/lessons/README.md"
  require (index.contains "## Would you fund the next month?" &&
    index.contains "How do organizations turn new technology into operating capability without losing control of execution?")
    "Preserve the investment case and its published operating question"
  let entries := String.intercalate "\n" ((index.splitOn "\n").filter (·.startsWith "- ["))
  let chapters := ((targets entries).filter (fun u => u.endsWith ".md" && !u.contains "/")).map ("lessons/" ++ ·)
  require (exactRoutes chapters stories && stories.length == cases.length)
    "Each case needs a distinct story with one entry in the story index"
  let details := (labeledTargets index "Technical breakdown").map ("lessons/" ++ ·)
  require (exactRoutes details (stories.map (· ++ "#technical-breakdown")))
    "The index must link to every technical section"
  let expected := names.filter (· != "SafetyMP")
  let missing := expected.filter (!cases.contains ·)
  let repeated := cases.filter fun r => cases.count r > 1
  require (covers cases expected)
    s!"Field guide coverage mismatch. Missing: {reprStr missing}; repeated: {reprStr repeated}"
  let archived := (inventory.filter fun e => e.repo != "SafetyMP" && e.archived).length
  let archivedNoun := if archived == 1 then "case" else "cases"
  let claim := s!"The field guide covers {cases.length - archived} interactive cases and {archived} archived written {archivedNoun}."
  let profile ← IO.FS.readFile "README.md"
  require (hasPositioning profile)
    "Check the profile opening and approach against the author's positioning"
  let published := labeledTargets guide "Published demo" ++ labeledTargets guide "Standalone demo"
  let linked := (targets profile).filter (·.startsWith "https://safetymp.github.io/")
  require (exactRoutes linked published) "Each distinct demo must appear exactly once on the profile"
  require (directDirectory profile published) "Put every live demo in the visible directory above the biography"
  let active := inventory.filter fun e => e.repo != "SafetyMP" && !e.archived
  let readmes := active.map fun e => "https://github.com/SafetyMP/" ++ e.repo ++ "/blob/main/README.md"
  let shortcuts := (targets profile).filter (·.endsWith "/blob/main/README.md")
  require (exactRoutes shortcuts readmes) "Link each active project README directly in the developer directory"
  require (profile.contains claim) ("Update the profile coverage sentence: " ++ claim)
  IO.println claim
