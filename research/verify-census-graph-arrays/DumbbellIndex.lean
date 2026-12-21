-- SPDX-License-Identifier: CC-BY-4.0
import AuthorGraphs

namespace DumbbellIndex

def numbered (p q bridgeLength : Nat) :
    Nat × Array (Nat × Nat) × List (List (Nat × List Nat)) :=
  let rightHub := p + bridgeLength - 1
  let lastBridgeEdge := p + (bridgeLength - 1)
  let firstRightEdge := p + bridgeLength
  let lastRightEdge := firstRightEdge + q - 1
  let leftCycle := (List.range p).map fun j => (j, if j + 1 = p then 0 else j + 1)
  let bridge := (List.range bridgeLength).map fun j =>
    (if j = 0 then 0 else p + j - 1, p + j)
  let rightCycle := (List.range q).map fun j =>
    (rightHub + j, if j + 1 = q then rightHub else firstRightEdge + j)
  let leftRotation := (0, [0, p - 1, p])
  (p + q + bridgeLength - 1, (leftCycle ++ bridge ++ rightCycle).toArray,
    [[leftRotation, (rightHub, [lastBridgeEdge, firstRightEdge, lastRightEdge])],
     [leftRotation, (rightHub, [lastBridgeEdge, lastRightEdge, firstRightEdge])]])

private def lengths : List (Nat × Nat × Nat) :=
  (List.range' 3 6).flatMap fun p =>
    (List.range' p (17 - 2 * p)).flatMap fun q =>
      (List.range' 1 (17 - p - q)).map fun bridgeLength => (p, q, bridgeLength)

private theorem mem_lengths (p q bridgeLength : Nat) (pMin : 3 ≤ p)
    (ordered : p ≤ q) (bridgePositive : 1 ≤ bridgeLength)
    (total : p + q + bridgeLength ≤ 17) : (p, q, bridgeLength) ∈ lengths := by
  apply List.mem_flatMap.mpr
  refine ⟨p, List.mem_range'_1.mpr ⟨pMin, by omega⟩, ?_⟩
  apply List.mem_flatMap.mpr
  refine ⟨q, List.mem_range'_1.mpr ⟨ordered, by omega⟩, ?_⟩
  exact List.mem_map.mpr ⟨bridgeLength, List.mem_range'_1.mpr ⟨bridgePositive, by omega⟩, rfl⟩

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
private theorem checked :
    lengths.all (fun (p, q, bridgeLength) =>
      decide (Thrackle.dumbbell p q bridgeLength = numbered p q bridgeLength)) = true := by
  decide +kernel

/-- The full vertex count, edge array and two rotations agree throughout
the range for the at-most-sixteen-vertices reduction. -/
theorem agrees (p q bridgeLength : Nat) (pMin : 3 ≤ p)
    (ordered : p ≤ q) (bridgePositive : 1 ≤ bridgeLength)
    (total : p + q + bridgeLength ≤ 17) :
    Thrackle.dumbbell p q bridgeLength = numbered p q bridgeLength :=
  of_decide_eq_true (List.all_eq_true.mp checked _ (mem_lengths p q bridgeLength pMin ordered bridgePositive total))

end DumbbellIndex

#print axioms DumbbellIndex.agrees
