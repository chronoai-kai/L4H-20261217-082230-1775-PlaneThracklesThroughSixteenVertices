import AuthorGraphs

namespace ThrackleCensusChecks

private def neighbors (edges : List (Nat × Nat)) (v : Nat) : List Nat :=
  edges.filterMap fun (a, b) => if a == v then some b else if b == v then some a else none

private def normalized (a b : Nat) : Nat × Nat :=
  (min a b, max a b)

def simpleGraph (n : Nat) (edges : List (Nat × Nat)) : Bool :=
  (edges.all fun (a, b) => a < n && b < n && a != b) &&
    decide ((edges.map fun e => normalized e.1 e.2).Nodup)

def excessTwoDegreeProfile (n : Nat) (edges : List (Nat × Nat)) : Bool :=
  let degrees := (List.range n).map fun v => (neighbors edges v).length
  degrees.all (fun d => 2 ≤ d && d ≤ 4) &&
    ((degrees.count 3 == 2 && degrees.count 4 == 0) ||
      (degrees.count 3 == 0 && degrees.count 4 == 1))

def noFourCycle (n : Nat) (edges : List (Nat × Nat)) : Bool :=
  let table := ((List.range n).map (neighbors edges)).toArray
  (List.range n).all fun v =>
    (List.range v).all fun u =>
      ((table[u]!.filter fun w => table[v]!.contains w).length ≤ 1)

def rotationRecordsAllIncidences (n : Nat) (edges : List (Nat × Nat))
    (rotation : List (Nat × List Nat)) : Bool :=
  let indexed := edges.zipIdx
  let incident := fun v => (indexed.filter fun (e, _) => e.1 == v || e.2 == v).map Prod.snd
  let branch := (List.range n).filter fun v => 2 < (incident v).length
  (rotation.length == branch.length) && decide ((rotation.map Prod.fst).Nodup) &&
    rotation.all fun (v, order) =>
      branch.contains v && order.length == (incident v).length &&
        decide order.Nodup && order.all (incident v).contains

def validEnumeratedInstance (n : Nat) (entry : String × Thrackle.Inst) : Bool :=
  let instanceGraph := entry.2
  let edges := instanceGraph.edges.toList
  instanceGraph.n == n &&
    edges.length == n + 1 &&
    simpleGraph n edges &&
    excessTwoDegreeProfile n edges &&
    noFourCycle n edges &&
    rotationRecordsAllIncidences n edges instanceGraph.rot

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2500000 in
theorem author_instances_valid_through_sixteen :
    ((List.range' 5 12).all fun n => (Thrackle.instances n).all (validEnumeratedInstance n)) = true := by
  decide

set_option maxRecDepth 4096 in
set_option maxHeartbeats 2500000 in
theorem author_instance_counts :
    (List.range' 5 12).map (fun n => (Thrackle.instances n).length) =
      [2, 4, 8, 14, 20, 28, 38, 48, 60, 74, 88, 104] := by
  decide

end ThrackleCensusChecks

#print axioms ThrackleCensusChecks.author_instances_valid_through_sixteen
#print axioms ThrackleCensusChecks.author_instance_counts
